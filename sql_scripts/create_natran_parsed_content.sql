-- ========================================================================
-- Tables PARSED_CONTENT pour Documents Juridiques Terranex
-- Parsing spécialisé par catégorie de documents
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- TABLE 1 : PARSED_CONTENT_CONTRATS
-- Parse tous les contrats avec les producteurs
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_contrats AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path) AS file_url,
    TO_FILE(BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path)) AS file_object,
    
    -- Parser le contenu du fichier (texte simple pour nos fichiers .txt)
    GET_STAGE_FILE_CONTENT('@terranex_documents_stage', relative_path) AS content,
    
    -- Extraire les métadonnées du nom de fichier
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    REGEXP_SUBSTR(filename, '^([^_]+)') AS type_contrat,
    REGEXP_SUBSTR(filename, '_([^_]+_[^_]+)_CTR') AS producteur,
    REGEXP_SUBSTR(filename, 'CTR-([0-9]{4})-') AS annee_contrat,
    REGEXP_SUBSTR(filename, 'CTR-[0-9]{4}-([0-9]+)') AS numero_contrat,
    
    -- Métadonnées additionnelles
    CURRENT_TIMESTAMP() AS parsed_at,
    'CONTRAT' AS document_type,
    'JURIDIQUE' AS document_category
    
FROM DIRECTORY(@terranex_documents_stage) 
WHERE relative_path ILIKE 'contrats/%'
  AND relative_path ILIKE '%.txt';

-- ========================================================================
-- TABLE 2 : PARSED_CONTENT_PROCEDURES
-- Parse toutes les procédures internes Terranex
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_procedures AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path) AS file_url,
    TO_FILE(BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path)) AS file_object,
    
    -- Parser le contenu
    GET_STAGE_FILE_CONTENT('@terranex_documents_stage', relative_path) AS content,
    
    -- Extraire métadonnées des procédures
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    REGEXP_SUBSTR(filename, '^(PROC-[^_]+)') AS code_procedure,
    REGEXP_SUBSTR(filename, 'PROC-([A-Z]+)-') AS domaine_procedure,
    REGEXP_SUBSTR(filename, 'PROC-[A-Z]+-([0-9]+)') AS numero_procedure,
    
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
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at,
    'PROCEDURE' AS document_type,
    'OPERATIONNEL' AS document_category
    
FROM DIRECTORY(@terranex_documents_stage) 
WHERE relative_path ILIKE 'procedures/%'
  AND relative_path ILIKE '%.txt';

-- ========================================================================
-- TABLE 3 : PARSED_CONTENT_REGLEMENTATION
-- Parse tous les textes réglementaires (CRE, arrêtés, code énergie)
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_reglementation AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path) AS file_url,
    TO_FILE(BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path)) AS file_object,
    
    -- Parser le contenu
    GET_STAGE_FILE_CONTENT('@terranex_documents_stage', relative_path) AS content,
    
    -- Extraire métadonnées réglementaires
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    
    -- Type de texte réglementaire
    CASE 
        WHEN filename ILIKE 'DELIBERATION%' THEN 'Délibération CRE'
        WHEN filename ILIKE 'ARRETE%' THEN 'Arrêté Ministériel'
        WHEN filename ILIKE 'CODE%' THEN 'Code Juridique'
        WHEN filename ILIKE '%CRE%' THEN 'Délibération CRE'
        ELSE 'Texte Réglementaire'
    END AS type_texte_reglementaire,
    
    -- Année du texte
    CASE 
        WHEN filename ILIKE 'DELIBERATION_CRE_%' THEN REGEXP_SUBSTR(filename, 'CRE_([0-9]{4})')
        WHEN filename ILIKE '%-%' THEN REGEXP_SUBSTR(filename, '([0-9]{4})-')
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
        WHEN filename ILIKE '%qualite%' THEN 'Qualité Gaz'
        WHEN filename ILIKE '%securite%' THEN 'Sécurité'
        WHEN filename ILIKE '%tarifs%' OR filename ILIKE '%injection%' THEN 'Tarifs et Injection'
        WHEN filename ILIKE '%raccordement%' THEN 'Raccordement'
        WHEN filename ILIKE '%reporting%' THEN 'Reporting'
        WHEN filename ILIKE '%sanctions%' THEN 'Sanctions et Pénalités'
        WHEN filename ILIKE '%environnement%' THEN 'Protection Environnement'
        WHEN filename ILIKE '%formation%' THEN 'Formation Personnel'
        WHEN filename ILIKE '%maintenance%' THEN 'Maintenance'
        WHEN filename ILIKE '%innovation%' THEN 'Innovation Technologique'
        ELSE 'Général'
    END AS sujet_principal,
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at,
    'REGLEMENTATION' AS document_type,
    'JURIDIQUE' AS document_category
    
FROM DIRECTORY(@terranex_documents_stage) 
WHERE relative_path ILIKE 'reglementation/%'
  AND relative_path ILIKE '%.txt';

-- ========================================================================
-- TABLE 4 : PARSED_CONTENT_TECHNIQUES
-- Parse tous les documents techniques spécialisés
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_techniques AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path) AS file_url,
    TO_FILE(BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path)) AS file_object,
    
    -- Parser le contenu
    GET_STAGE_FILE_CONTENT('@terranex_documents_stage', relative_path) AS content,
    
    -- Extraire métadonnées techniques
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    REGEXP_SUBSTR(filename, 'TECH_([^_]+_[^_]+)') AS technologie,
    REGEXP_SUBSTR(filename, 'TECH_[^_]+_[^_]+_([^.]+)') AS type_document_technique,
    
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
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at,
    'TECHNIQUE' AS document_type,
    'OPERATIONNEL' AS document_category
    
FROM DIRECTORY(@terranex_documents_stage) 
WHERE relative_path ILIKE 'documents_techniques/%'
  AND relative_path ILIKE '%.txt';

-- ========================================================================
-- TABLE 5 : PARSED_CONTENT_RAPPORTS (Rapports de sites existants)
-- Parse les rapports de performance des sites
-- ========================================================================

CREATE OR REPLACE TABLE parsed_content_rapports AS 
SELECT 
    relative_path,
    BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path) AS file_url,
    TO_FILE(BUILD_STAGE_FILE_URL('@terranex_documents_stage', relative_path)) AS file_object,
    
    -- Parser le contenu
    GET_STAGE_FILE_CONTENT('@terranex_documents_stage', relative_path) AS content,
    
    -- Extraire métadonnées des rapports
    REGEXP_SUBSTR(relative_path, '[^/]+$') AS filename,
    REGEXP_SUBSTR(filename, 'terranex_rapport_site_([0-9]+)') AS numero_site_rapport,
    
    -- Métadonnées
    CURRENT_TIMESTAMP() AS parsed_at,
    'RAPPORT' AS document_type,
    'PERFORMANCE' AS document_category
    
FROM DIRECTORY(@terranex_documents_stage) 
WHERE relative_path ILIKE 'terranex_docs/%'
  AND relative_path ILIKE '%.txt';

-- ========================================================================
-- VUE UNIFIÉE : ALL_TERRANEX_DOCUMENTS
-- Vue consolidée de tous les documents parsés
-- ========================================================================

CREATE OR REPLACE VIEW all_terranex_documents AS
SELECT 
    relative_path,
    file_url,
    content,
    filename,
    document_type,
    document_category,
    parsed_at,
    
    -- Champs spécifiques contrats
    NULL AS type_contrat,
    NULL AS producteur,
    NULL AS annee_contrat,
    
    -- Champs spécifiques procédures  
    NULL AS code_procedure,
    NULL AS domaine_procedure,
    
    -- Champs spécifiques réglementation
    type_texte_reglementaire,
    annee_texte,
    numero_texte,
    sujet_principal,
    
    -- Champs techniques
    NULL AS technologie,
    NULL AS categorie_technique
    
FROM parsed_content_reglementation

UNION ALL

SELECT 
    relative_path, file_url, content, filename, document_type, document_category, parsed_at,
    type_contrat, producteur, annee_contrat,
    NULL, NULL,
    NULL, NULL, NULL, NULL,
    NULL, NULL
FROM parsed_content_contrats

UNION ALL

SELECT 
    relative_path, file_url, content, filename, document_type, document_category, parsed_at,
    NULL, NULL, NULL,
    code_procedure, domaine_procedure,
    NULL, NULL, NULL, NULL,
    NULL, NULL
FROM parsed_content_procedures

UNION ALL

SELECT 
    relative_path, file_url, content, filename, document_type, document_category, parsed_at,
    NULL, NULL, NULL,
    NULL, NULL,
    NULL, NULL, NULL, NULL,
    technologie, categorie_technique
FROM parsed_content_techniques

UNION ALL

SELECT 
    relative_path, file_url, content, filename, document_type, document_category, parsed_at,
    NULL, NULL, NULL,
    NULL, NULL,
    NULL, NULL, NULL, NULL,
    NULL, NULL
FROM parsed_content_rapports;

-- ========================================================================
-- STATISTIQUES ET VÉRIFICATIONS
-- ========================================================================

-- Statistiques par type de document
SELECT 
    'CONTRATS' AS type_doc,
    COUNT(*) AS nb_documents,
    ROUND(AVG(LENGTH(content)), 0) AS taille_moyenne_chars,
    COUNT(DISTINCT producteur) AS nb_producteurs_distincts,
    COUNT(DISTINCT annee_contrat) AS nb_annees_distinctes
FROM parsed_content_contrats

UNION ALL

SELECT 
    'PROCEDURES',
    COUNT(*),
    ROUND(AVG(LENGTH(content)), 0),
    COUNT(DISTINCT domaine_procedure),
    COUNT(DISTINCT SUBSTR(code_procedure, 1, 8))
FROM parsed_content_procedures

UNION ALL

SELECT 
    'REGLEMENTATION',
    COUNT(*),
    ROUND(AVG(LENGTH(content)), 0),
    COUNT(DISTINCT type_texte_reglementaire),
    COUNT(DISTINCT annee_texte)
FROM parsed_content_reglementation

UNION ALL

SELECT 
    'TECHNIQUES',
    COUNT(*),
    ROUND(AVG(LENGTH(content)), 0),
    COUNT(DISTINCT technologie),
    COUNT(DISTINCT categorie_technique)
FROM parsed_content_techniques

UNION ALL

SELECT 
    'RAPPORTS',
    COUNT(*),
    ROUND(AVG(LENGTH(content)), 0),
    NULL,
    NULL
FROM parsed_content_rapports;

-- Vérification du parsing
SELECT 
    'Total documents parsés' AS metric,
    COUNT(*)::VARCHAR AS value
FROM all_terranex_documents

UNION ALL

SELECT 
    'Documents avec contenu',
    COUNT(CASE WHEN LENGTH(content) > 100 THEN 1 END)::VARCHAR
FROM all_terranex_documents

UNION ALL

SELECT 
    'Taille moyenne contenu (chars)',
    ROUND(AVG(LENGTH(content)), 0)::VARCHAR
FROM all_terranex_documents

UNION ALL

SELECT 
    'Types de documents',
    COUNT(DISTINCT document_type)::VARCHAR
FROM all_terranex_documents;

-- Aperçu des documents par catégorie
SELECT 
    document_type,
    document_category,
    COUNT(*) AS nb_documents,
    ROUND(AVG(LENGTH(content)), 0) AS taille_moyenne,
    MIN(parsed_at) AS premier_parsing,
    MAX(parsed_at) AS dernier_parsing
FROM all_terranex_documents
GROUP BY document_type, document_category
ORDER BY nb_documents DESC;

SELECT 'Tables parsed_content créées avec succès !' AS status;
