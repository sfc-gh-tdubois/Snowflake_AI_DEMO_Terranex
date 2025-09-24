-- ========================================================================
-- PARSING ET CORTEX SEARCH TERRANEX FINAL
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- 1. CRÉER LA TABLE PARSED_CONTENT
-- ========================================================================

CREATE OR REPLACE TABLE TERRANEX_PARSED_CONTENT AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@TERRANEX_DOCUMENTS_STAGE', relative_path) AS file_url,
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    
    -- Classification par répertoire
    CASE 
        WHEN relative_path ILIKE 'finance/contrats/%' THEN 'CONTRAT'
        WHEN relative_path ILIKE 'finance/%' THEN 'FINANCE'
        WHEN relative_path ILIKE 'hr/%' THEN 'RH'
        WHEN relative_path ILIKE 'marketing/%' THEN 'MARKETING'
        WHEN relative_path ILIKE 'sales/%' THEN 'VENTES'
        ELSE 'AUTRE'
    END AS document_type,
    
    -- Titre du document
    REPLACE(REPLACE(REGEXP_SUBSTR(relative_path, '[^/]+$'), '_', ' '), '.pdf', '') AS titre_document,
    
    -- Parser le contenu avec Cortex
    SNOWFLAKE.CORTEX.PARSE_DOCUMENT(
        @TERRANEX_DOCUMENTS_STAGE,
        relative_path,
        {'mode':'LAYOUT'}
    ):content::string AS content,
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at
    
FROM DIRECTORY(@TERRANEX_DOCUMENTS_STAGE) 
WHERE relative_path ILIKE '%.pdf' 
   OR relative_path ILIKE '%.docx'
   OR relative_path ILIKE '%.md';

-- ========================================================================
-- 2. SERVICES CORTEX SEARCH
-- ========================================================================

-- Service global Terranex
CREATE OR REPLACE CORTEX SEARCH SERVICE search_all_Terranex_docs
    ON content
    ATTRIBUTES relative_path, filename, titre_document, file_url, document_type
    WAREHOUSE = TERRANEX_DEMO_WH
    TARGET_LAG = '30 day'
    EMBEDDING_MODEL = 'snowflake-arctic-embed-l-v2.0'
    AS (
        SELECT
            relative_path,
            filename,
            titre_document,
            file_url,
            document_type,
            content
        FROM TERRANEX_PARSED_CONTENT
        WHERE content IS NOT NULL
    );

-- Service Finance
CREATE OR REPLACE CORTEX SEARCH SERVICE search_finance_Terranex
    ON content
    ATTRIBUTES relative_path, filename, titre_document, file_url
    WAREHOUSE = TERRANEX_DEMO_WH
    TARGET_LAG = '30 day'
    EMBEDDING_MODEL = 'snowflake-arctic-embed-l-v2.0'
    AS (
        SELECT
            relative_path,
            filename,
            titre_document,
            file_url,
            content
        FROM TERRANEX_PARSED_CONTENT
        WHERE document_type IN ('FINANCE', 'CONTRAT')
    );

-- Service RH
CREATE OR REPLACE CORTEX SEARCH SERVICE search_rh_Terranex
    ON content
    ATTRIBUTES relative_path, filename, titre_document, file_url
    WAREHOUSE = TERRANEX_DEMO_WH
    TARGET_LAG = '30 day'
    EMBEDDING_MODEL = 'snowflake-arctic-embed-l-v2.0'
    AS (
        SELECT
            relative_path,
            filename,
            titre_document,
            file_url,
            content
        FROM TERRANEX_PARSED_CONTENT
        WHERE document_type = 'RH'
    );

-- ========================================================================
-- 3. VÉRIFICATIONS FINALES
-- ========================================================================

-- Statistiques des documents
SELECT 
    'DOCUMENTS TERRANEX PARSÉS' AS section,
    '' AS type_doc,
    '' AS nb_docs
UNION ALL
SELECT 
    '',
    document_type,
    COUNT(*)::VARCHAR
FROM TERRANEX_PARSED_CONTENT 
GROUP BY document_type
ORDER BY type_doc;

-- Services Cortex Search créés
SHOW CORTEX SEARCH SERVICES LIKE '%Terranex%';

SELECT 'PARSING ET CORTEX SEARCH TERRANEX TERMINÉS !' AS status;


