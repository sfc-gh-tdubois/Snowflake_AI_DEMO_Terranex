-- ========================================================================
-- SERVICES CORTEX SEARCH TERRANEX AVEC 1000+ DOCUMENTS
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- Service global Terranex (tous documents)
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

-- Service Contrats Terranex (769 contrats)
CREATE OR REPLACE CORTEX SEARCH SERVICE search_contrats_Terranex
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
        WHERE document_type = 'CONTRAT'
    );

-- Service Techniques Terranex (16 docs)
CREATE OR REPLACE CORTEX SEARCH SERVICE search_techniques_Terranex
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
        WHERE document_type = 'TECHNIQUE'
    );

-- Service Procédures Terranex (130 procédures)
CREATE OR REPLACE CORTEX SEARCH SERVICE search_procedures_Terranex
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
        WHERE document_type = 'PROCEDURE'
    );

-- Service Réglementation Terranex (88 textes)
CREATE OR REPLACE CORTEX SEARCH SERVICE search_reglementation_Terranex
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
        WHERE document_type = 'REGLEMENTATION'
    );

-- Vérification finale
SHOW CORTEX SEARCH SERVICES LIKE '%Terranex%';

SELECT 'Services Cortex Search Terranex créés avec 1000+ documents !' AS status;


