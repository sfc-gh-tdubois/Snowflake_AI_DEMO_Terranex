-- ========================================================================
-- Table PARSED_CONTENT finale pour documents Terranex
-- Version simplifiée et fonctionnelle
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- Table principale pour tous les documents Terranex
CREATE OR REPLACE TABLE SF_AI_DEMO.DEMO_SCHEMA.natran_parsed_content AS
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@SF_AI_DEMO.DEMO_SCHEMA.natran_documents_stage', relative_path) AS file_url,
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    
    -- Classification par type de document
    CASE 
        WHEN relative_path ILIKE 'contrats/%' THEN 'CONTRAT'
        WHEN relative_path ILIKE 'procedures/%' THEN 'PROCEDURE'
        WHEN relative_path ILIKE 'reglementation/%' THEN 'REGLEMENTATION'
        WHEN relative_path ILIKE 'documents_techniques/%' THEN 'TECHNIQUE'
        WHEN relative_path ILIKE 'natran_docs/%' THEN 'RAPPORT'
        ELSE 'AUTRE'
    END AS document_type,
    
    -- Titre du document
    REPLACE(REPLACE(REGEXP_SUBSTR(relative_path, '[^/]+$'), '_', ' '), '.txt', '') AS titre_document,
    
    -- Métadonnées de parsing
    CURRENT_TIMESTAMP() AS parsed_at
    
FROM DIRECTORY(@SF_AI_DEMO.DEMO_SCHEMA.natran_documents_stage)
WHERE relative_path ILIKE '%.txt';

-- Statistiques de vérification
SELECT 
    'Total documents parsés' AS metric,
    COUNT(*)::VARCHAR AS value
FROM SF_AI_DEMO.DEMO_SCHEMA.natran_parsed_content

UNION ALL

SELECT 
    'Documents par type',
    document_type || ': ' || COUNT(*)::VARCHAR
FROM SF_AI_DEMO.DEMO_SCHEMA.natran_parsed_content
GROUP BY document_type

UNION ALL

SELECT 
    'Première création',
    TO_CHAR(MIN(parsed_at), 'YYYY-MM-DD HH24:MI:SS')
FROM SF_AI_DEMO.DEMO_SCHEMA.natran_parsed_content;

SELECT 'Table natran_parsed_content créée avec succès !' AS status;
