-- ========================================================================
-- Tables PARSED_CONTENT pour Documents Terranex (Version Simplifiée)
-- Métadonnées et URLs pour préparation Cortex Search
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- TABLE 1 : PARSED_CONTENT_CONTRATS
-- Métadonnées des contrats avec URLs
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_contrats AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@natran_documents_stage', relative_path) AS file_url,
    
    -- Extraire les métadonnées du nom de fichier
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), '^([^_]+)') AS type_contrat,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), '_([^_]+_[^_]+)_CTR') AS producteur,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), 'CTR-([0-9]{4})-') AS annee_contrat,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), 'CTR-[0-9]{4}-([0-9]+)') AS numero_contrat,
    
    -- Titre lisible
    REPLACE(REPLACE(type_contrat, '_', ' '), 'contrat', 'Contrat') AS titre_contrat,
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at,
    'CONTRAT' AS document_type,
    'JURIDIQUE' AS document_category
    
FROM DIRECTORY(@natran_documents_stage) 
WHERE relative_path ILIKE 'contrats/%'
  AND relative_path ILIKE '%.txt';

-- ========================================================================
-- TABLE 2 : PARSED_CONTENT_PROCEDURES
-- Métadonnées des procédures internes
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_procedures AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@natran_documents_stage', relative_path) AS file_url,
    
    -- Extraire métadonnées des procédures
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), '^(PROC-[^_]+)') AS code_procedure,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), 'PROC-([A-Z]+)-') AS domaine_procedure,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), 'PROC-[A-Z]+-([0-9]+)') AS numero_procedure,
    
    -- Classification par domaine
    CASE 
        WHEN filename ILIKE '%QUAL%' THEN 'Qualité'
        WHEN filename ILIKE '%OPER%' THEN 'Exploitation'
        WHEN filename ILIKE '%SECU%' THEN 'Sécurité'
        WHEN filename ILIKE '%MAIN%' THEN 'Maintenance'
        WHEN filename ILIKE '%REG%' THEN 'Réglementaire'
        WHEN filename ILIKE '%COM%' THEN 'Commercial'
        WHEN filename ILIKE '%TEC%' THEN 'Technique'
        WHEN filename ILIKE '%ENV%' THEN 'Environnement'
        ELSE 'Général'
    END AS domaine_metier,
    
    -- Titre lisible
    REPLACE(REPLACE(SUBSTR(filename, POSITION('_' IN filename) + 1), '_', ' '), '.txt', '') AS titre_procedure,
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at,
    'PROCEDURE' AS document_type,
    'OPERATIONNEL' AS document_category
    
FROM DIRECTORY(@natran_documents_stage) 
WHERE relative_path ILIKE 'procedures/%'
  AND relative_path ILIKE '%.txt';

-- ========================================================================
-- TABLE 3 : PARSED_CONTENT_REGLEMENTATION
-- Métadonnées des textes réglementaires
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_reglementation AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@natran_documents_stage', relative_path) AS file_url,
    
    -- Extraire métadonnées réglementaires
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    
    -- Type de texte réglementaire
    CASE 
        WHEN filename ILIKE 'DELIBERATION%' THEN 'Délibération CRE'
        WHEN filename ILIKE 'ARRETE%' THEN 'Arrêté Ministériel'
        WHEN filename ILIKE 'CODE%' THEN 'Code Juridique'
        WHEN filename ILIKE '%CRE%' THEN 'Délibération CRE'
        WHEN filename ILIKE '%-%' AND filename NOT ILIKE 'CODE%' THEN 'Délibération CRE'
        ELSE 'Texte Réglementaire'
    END AS type_texte_reglementaire,
    
    -- Année du texte
    CASE 
        WHEN filename ILIKE 'DELIBERATION_CRE_%' THEN REGEXP_SUBSTR(filename, 'CRE_([0-9]{4})')
        WHEN filename ILIKE 'ARRETE-%' THEN REGEXP_SUBSTR(filename, 'ARRETE-([0-9]{4})-')
        WHEN filename ILIKE '%-%' THEN REGEXP_SUBSTR(filename, '^([0-9]{4})-')
        ELSE NULL
    END AS annee_texte,
    
    -- Numéro de délibération/arrêté
    CASE 
        WHEN filename ILIKE 'DELIBERATION%' THEN REGEXP_SUBSTR(filename, 'CRE_[0-9]{4}_([0-9]+)')
        WHEN filename ILIKE 'ARRETE%' THEN REGEXP_SUBSTR(filename, 'ARRETE-[0-9]{4}-([0-9]+)')
        WHEN filename ILIKE '%-%' THEN REGEXP_SUBSTR(filename, '[0-9]{4}-([0-9]+)')
        ELSE NULL
    END AS numero_texte,
    
    -- Sujet principal (extrait du nom de fichier)
    CASE 
        WHEN filename ILIKE '%qualite%' OR filename ILIKE '%Qualite%' THEN 'Qualité Gaz'
        WHEN filename ILIKE '%securite%' OR filename ILIKE '%Sécurité%' THEN 'Sécurité'
        WHEN filename ILIKE '%tarifs%' OR filename ILIKE '%injection%' THEN 'Tarifs et Injection'
        WHEN filename ILIKE '%raccordement%' THEN 'Raccordement'
        WHEN filename ILIKE '%reporting%' THEN 'Reporting'
        WHEN filename ILIKE '%sanctions%' OR filename ILIKE '%pénalités%' THEN 'Sanctions et Pénalités'
        WHEN filename ILIKE '%environnement%' THEN 'Protection Environnement'
        WHEN filename ILIKE '%formation%' THEN 'Formation Personnel'
        WHEN filename ILIKE '%maintenance%' THEN 'Maintenance'
        WHEN filename ILIKE '%innovation%' THEN 'Innovation Technologique'
        WHEN filename ILIKE '%equilibrage%' OR filename ILIKE '%Équilibrage%' THEN 'Équilibrage Réseau'
        WHEN filename ILIKE '%comptage%' THEN 'Comptage et Mesure'
        WHEN filename ILIKE '%cybersecurite%' THEN 'Cybersécurité'
        ELSE 'Général'
    END AS sujet_principal,
    
    -- Titre lisible
    REPLACE(REPLACE(filename, '_', ' '), '.txt', '') AS titre_document,
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at,
    'REGLEMENTATION' AS document_type,
    'JURIDIQUE' AS document_category
    
FROM DIRECTORY(@natran_documents_stage) 
WHERE relative_path ILIKE 'reglementation/%'
  AND relative_path ILIKE '%.txt';

-- ========================================================================
-- TABLE 4 : PARSED_CONTENT_TECHNIQUES
-- Métadonnées des documents techniques
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_techniques AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@natran_documents_stage', relative_path) AS file_url,
    
    -- Extraire métadonnées techniques
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), 'TECH_([^_]+_[^_]+)') AS technologie,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), 'TECH_[^_]+_[^_]+_([^.]+)') AS type_document_technique,
    
    -- Classification technologie
    CASE 
        WHEN filename ILIKE '%Méthanisation_Liquide%' THEN 'Méthanisation Voie Liquide'
        WHEN filename ILIKE '%Méthanisation_Sèche%' THEN 'Méthanisation Voie Sèche'
        WHEN filename ILIKE '%Pyrogazéification%' THEN 'Pyrogazéification'
        WHEN filename ILIKE '%Gazéification_Plasma%' THEN 'Gazéification Plasma'
        ELSE 'Technologie Générale'
    END AS technologie_production,
    
    -- Type de document technique
    CASE 
        WHEN filename ILIKE '%Guide_Raccordement%' THEN 'Guide de Raccordement'
        WHEN filename ILIKE '%Spécifications_Qualité%' THEN 'Spécifications Qualité'
        WHEN filename ILIKE '%Procédures_Maintenance%' THEN 'Procédures Maintenance'
        WHEN filename ILIKE '%Manuel_Sécurité%' THEN 'Manuel Sécurité'
        ELSE 'Document Technique Général'
    END AS categorie_technique,
    
    -- Titre lisible
    REPLACE(REPLACE(filename, '_', ' '), '.txt', '') AS titre_document,
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at,
    'TECHNIQUE' AS document_type,
    'OPERATIONNEL' AS document_category
    
FROM DIRECTORY(@natran_documents_stage) 
WHERE relative_path ILIKE 'documents_techniques/%'
  AND relative_path ILIKE '%.txt';

-- ========================================================================
-- TABLE 5 : PARSED_CONTENT_RAPPORTS
-- Métadonnées des rapports de sites
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_rapports AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@natran_documents_stage', relative_path) AS file_url,
    
    -- Extraire métadonnées des rapports
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    REGEXP_SUBSTR(REGEXP_SUBSTR(relative_path, '[^/]+$'), 'natran_rapport_site_([0-9]+)') AS numero_site_rapport,
    
    -- Titre lisible
    'Rapport de Site Terranex #' || numero_site_rapport AS titre_document,
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at,
    'RAPPORT' AS document_type,
    'PERFORMANCE' AS document_category
    
FROM DIRECTORY(@natran_documents_stage) 
WHERE relative_path ILIKE 'natran_docs/%'
  AND relative_path ILIKE '%.txt';

-- Statistiques finales
SELECT 'Tables parsed_content créées avec succès !' AS status;
