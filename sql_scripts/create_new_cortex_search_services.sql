-- ========================================================================
-- NOUVEAUX SERVICES CORTEX SEARCH TERRANEX
-- Services avec nouveaux noms sans suffixe _code_generated
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- SUPPRESSION DES ANCIENS SERVICES
-- ========================================================================

DROP CORTEX SEARCH SERVICE IF EXISTS search_contrats_natran_code_generated;
DROP CORTEX SEARCH SERVICE IF EXISTS search_procedures_natran_code_generated;
DROP CORTEX SEARCH SERVICE IF EXISTS search_reglementation_natran_code_generated;
DROP CORTEX SEARCH SERVICE IF EXISTS search_techniques_natran_code_generated;
DROP CORTEX SEARCH SERVICE IF EXISTS search_all_natran_docs_code_generated;

-- ========================================================================
-- CRÉATION DES NOUVEAUX SERVICES CORTEX SEARCH
-- ========================================================================

-- Service 1: Contrats Terranex
CREATE OR REPLACE CORTEX SEARCH SERVICE search_contrats_Terranex
    ON content
    ATTRIBUTES relative_path, filename, titre_document, file_url
    WAREHOUSE = SNOW_INTELLIGENCE_DEMO_WH
    TARGET_LAG = '30 day'
    EMBEDDING_MODEL = 'snowflake-arctic-embed-l-v2.0'
    AS (
        SELECT
            relative_path,
            filename,
            titre_document,
            file_url,
            content
        FROM terranex_parsed_content
        WHERE document_type = 'CONTRAT'
    );

-- Service 2: Procédures Terranex
CREATE OR REPLACE CORTEX SEARCH SERVICE search_procedures_Terranex
    ON content
    ATTRIBUTES relative_path, filename, titre_document, file_url
    WAREHOUSE = SNOW_INTELLIGENCE_DEMO_WH
    TARGET_LAG = '30 day'
    EMBEDDING_MODEL = 'snowflake-arctic-embed-l-v2.0'
    AS (
        SELECT
            relative_path,
            filename,
            titre_document,
            file_url,
            content
        FROM terranex_parsed_content
        WHERE document_type = 'PROCEDURE'
    );

-- Service 3: Réglementation Terranex
CREATE OR REPLACE CORTEX SEARCH SERVICE search_reglementation_Terranex
    ON content
    ATTRIBUTES relative_path, filename, titre_document, file_url
    WAREHOUSE = SNOW_INTELLIGENCE_DEMO_WH
    TARGET_LAG = '30 day'
    EMBEDDING_MODEL = 'snowflake-arctic-embed-l-v2.0'
    AS (
        SELECT
            relative_path,
            filename,
            titre_document,
            file_url,
            content
        FROM terranex_parsed_content
        WHERE document_type = 'REGLEMENTATION'
    );

-- Service 4: Documentation Technique Terranex
CREATE OR REPLACE CORTEX SEARCH SERVICE search_techniques_Terranex
    ON content
    ATTRIBUTES relative_path, filename, titre_document, file_url
    WAREHOUSE = SNOW_INTELLIGENCE_DEMO_WH
    TARGET_LAG = '30 day'
    EMBEDDING_MODEL = 'snowflake-arctic-embed-l-v2.0'
    AS (
        SELECT
            relative_path,
            filename,
            titre_document,
            file_url,
            content
        FROM terranex_parsed_content
        WHERE document_type = 'TECHNIQUE'
    );

-- Service 5: Recherche Globale Terranex
CREATE OR REPLACE CORTEX SEARCH SERVICE search_all_Terranex_docs
    ON content
    ATTRIBUTES relative_path, filename, titre_document, file_url, document_type
    WAREHOUSE = SNOW_INTELLIGENCE_DEMO_WH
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
        FROM terranex_parsed_content
        WHERE content IS NOT NULL
    );

-- ========================================================================
-- VÉRIFICATION DES NOUVEAUX SERVICES
-- ========================================================================

-- Lister tous les services Cortex Search Terranex
SHOW CORTEX SEARCH SERVICES LIKE '%Terranex%';

-- Statistiques par service
SELECT 
    'SERVICES CORTEX SEARCH TERRANEX CRÉÉS' AS section,
    '' AS service_name,
    '' AS nb_documents

UNION ALL

SELECT 
    '',
    'search_contrats_Terranex',
    COUNT(*)::VARCHAR
FROM terranex_parsed_content
WHERE document_type = 'CONTRAT'

UNION ALL

SELECT 
    '',
    'search_procedures_Terranex', 
    COUNT(*)::VARCHAR
FROM terranex_parsed_content
WHERE document_type = 'PROCEDURE'

UNION ALL

SELECT 
    '',
    'search_reglementation_Terranex',
    COUNT(*)::VARCHAR
FROM terranex_parsed_content
WHERE document_type = 'REGLEMENTATION'

UNION ALL

SELECT 
    '',
    'search_techniques_Terranex',
    COUNT(*)::VARCHAR
FROM terranex_parsed_content
WHERE document_type = 'TECHNIQUE'

UNION ALL

SELECT 
    '',
    'search_all_Terranex_docs',
    COUNT(*)::VARCHAR
FROM terranex_parsed_content;

SELECT 'Nouveaux services Cortex Search Terranex créés avec succès !' AS status;






