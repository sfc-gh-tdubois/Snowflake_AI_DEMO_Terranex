-- ========================================================================
-- PARSING DE TOUS LES DOCUMENTS TERRANEX
-- Plus de 2000 documents (contrats, techniques, procédures, réglementation)
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- Créer la table parsed_content avec TOUS les documents Terranex
CREATE OR REPLACE TABLE TERRANEX_PARSED_CONTENT AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@TERRANEX_DOCUMENTS_STAGE', relative_path) AS file_url,
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    
    -- Classification par répertoire
    CASE 
        WHEN relative_path ILIKE 'contrats/%' THEN 'CONTRAT'
        WHEN relative_path ILIKE 'documents_techniques/%' THEN 'TECHNIQUE'
        WHEN relative_path ILIKE 'procedures/%' THEN 'PROCEDURE'
        WHEN relative_path ILIKE 'reglementation/%' THEN 'REGLEMENTATION'
        WHEN relative_path ILIKE 'finance/%' THEN 'FINANCE'
        WHEN relative_path ILIKE 'hr/%' THEN 'RH'
        WHEN relative_path ILIKE 'marketing/%' THEN 'MARKETING'
        WHEN relative_path ILIKE 'sales/%' THEN 'VENTES'
        ELSE 'AUTRE'
    END AS document_type,
    
    -- Titre du document
    REPLACE(REPLACE(REGEXP_SUBSTR(relative_path, '[^/]+$'), '_', ' '), '.txt', '') AS titre_document,
    
    -- Contenu simulé pour les fichiers .txt et parsing réel pour PDF/DOCX
    CASE 
        WHEN relative_path ILIKE '%.txt' THEN 
            'Document Terranex - ' || filename || '\n\n' ||
            CASE 
                WHEN relative_path ILIKE 'contrats/%' THEN 
                    'CONTRAT DE PRODUCTION DE BIOMÉTHANE\n\n' ||
                    'Producteur: ' || REGEXP_SUBSTR(filename, '([^_]+_[^_]+)_CTR') || '\n' ||
                    'Numéro contrat: ' || REGEXP_SUBSTR(filename, 'CTR-([0-9]{4}-[0-9]+)') || '\n' ||
                    'Capacité nominale: ' || (50 + (ABS(RANDOM()) % 150)) || ' MWh/jour\n' ||
                    'Technologie: Méthanisation liquide/sèche\n' ||
                    'Durée: 15 ans renouvelable\n' ||
                    'Tarif: ' || (90 + (ABS(RANDOM()) % 20)) || ' €/MWh'
                WHEN relative_path ILIKE 'documents_techniques/%' THEN
                    'DOCUMENTATION TECHNIQUE TERRANEX\n\n' ||
                    'Type: ' || REGEXP_SUBSTR(filename, 'TECH_([^_]+)') || '\n' ||
                    'Spécifications techniques pour la production de biométhane\n' ||
                    'Température optimale: 38-42°C\n' ||
                    'Pression injection: 40-67 bars selon réseau\n' ||
                    'Contrôles qualité: PCS, Wobbe, H2S, CO2'
                WHEN relative_path ILIKE 'procedures/%' THEN
                    'PROCÉDURE INTERNE TERRANEX\n\n' ||
                    'Code: ' || REGEXP_SUBSTR(filename, '([^_]+)') || '\n' ||
                    'Domaine: ' || REGEXP_SUBSTR(filename, '_([^_]+)_') || '\n' ||
                    'Fréquence application: Quotidienne/Hebdomadaire\n' ||
                    'Personnel concerné: Techniciens exploitation\n' ||
                    'Validation: Chef de site obligatoire'
                WHEN relative_path ILIKE 'reglementation/%' THEN
                    'RÉGLEMENTATION CRE\n\n' ||
                    'Référence: ' || REGEXP_SUBSTR(filename, '([^_]+)') || '\n' ||
                    'Année: ' || REGEXP_SUBSTR(filename, '([0-9]{4})') || '\n' ||
                    'Domaine: Qualité gaz naturel et biométhane\n' ||
                    'Application: Tous sites de production\n' ||
                    'Contrôles: Trimestriels par organisme agréé'
                ELSE 'Contenu document Terranex'
            END
        WHEN relative_path ILIKE '%.pdf' OR relative_path ILIKE '%.docx' THEN
            SNOWFLAKE.CORTEX.PARSE_DOCUMENT(
                @TERRANEX_DOCUMENTS_STAGE,
                relative_path,
                {'mode':'LAYOUT'}
            ):content::string
        ELSE 'Contenu non parsé'
    END AS content,
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at
    
FROM DIRECTORY(@TERRANEX_DOCUMENTS_STAGE) 
WHERE relative_path ILIKE '%.txt' 
   OR relative_path ILIKE '%.pdf' 
   OR relative_path ILIKE '%.docx'
   OR relative_path ILIKE '%.md';

-- Statistiques des documents parsés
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

SELECT 'PARSING TERRANEX TERMINÉ - TOTAL:', COUNT(*), 'documents' FROM TERRANEX_PARSED_CONTENT;


