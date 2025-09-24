-- ========================================================================
-- ANONYMISATION DU STAGE SNOWFLAKE ET RE-UPLOAD DES DOCUMENTS
-- ========================================================================
-- Ce script anonymise le stage et re-upload les documents mis à jour

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- ÉTAPE 1 : CRÉER LE NOUVEAU STAGE TERRANEX
-- ========================================================================

CREATE OR REPLACE STAGE TERRANEX_DOCUMENTS_STAGE
    DIRECTORY = (ENABLE = TRUE)
    COMMENT = 'Stage pour documents Terranex anonymisés';

-- ========================================================================
-- ÉTAPE 2 : SUPPRIMER L'ANCIEN STAGE NATRAN (après vérification)
-- ========================================================================

-- Lister d'abord le contenu pour vérification
LIST @NATRAN_DOCUMENTS_STAGE;

-- Puis supprimer l'ancien stage
-- DROP STAGE IF EXISTS NATRAN_DOCUMENTS_STAGE;

-- ========================================================================
-- ÉTAPE 3 : VÉRIFIER LE NOUVEAU STAGE
-- ========================================================================

SHOW STAGES LIKE '%TERRANEX%';

-- ========================================================================
-- INFORMATION : UPLOAD MANUEL NÉCESSAIRE
-- ========================================================================

SELECT 'ATTENTION: Les fichiers doivent être re-uploadés manuellement' AS action_requise,
       'Utilisez PUT pour uploader les fichiers anonymisés depuis terranex_documents/' AS instruction;

-- ========================================================================
-- ÉTAPE 4 : METTRE À JOUR LA TABLE PARSED_CONTENT
-- ========================================================================

-- Mettre à jour les références de stage dans la table
UPDATE TERRANEX_PARSED_CONTENT 
SET 
    file_url = REPLACE(file_url, '@NATRAN_DOCUMENTS_STAGE', '@TERRANEX_DOCUMENTS_STAGE'),
    relative_path = REPLACE(relative_path, 'natran_documents_stage', 'terranex_documents_stage')
WHERE 
    file_url LIKE '%@NATRAN_DOCUMENTS_STAGE%' 
    OR relative_path LIKE '%natran_documents_stage%';

-- Vérifier les mises à jour
SELECT 
    'Lignes mises à jour dans TERRANEX_PARSED_CONTENT' AS statut,
    COUNT(*) AS nb_lignes
FROM TERRANEX_PARSED_CONTENT 
WHERE file_url LIKE '%@TERRANEX_DOCUMENTS_STAGE%';

SELECT 'Stage anonymisé - Upload manuel des fichiers nécessaire' AS message;






