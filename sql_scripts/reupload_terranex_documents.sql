-- ========================================================================
-- RE-UPLOAD DES DOCUMENTS TERRANEX ANONYMISÉS
-- ========================================================================
-- Ce script upload les documents anonymisés vers le nouveau stage Terranex

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- ÉTAPE 1 : UPLOADER LES DOCUMENTS ANONYMISÉS DEPUIS LE RÉPERTOIRE LOCAL
-- ========================================================================

-- Upload des contrats anonymisés
PUT file://unstructured_docs/terranex_legal/contrats/* @TERRANEX_DOCUMENTS_STAGE/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Upload des procédures anonymisées  
PUT file://unstructured_docs/terranex_legal/procedures_internes/* @TERRANEX_DOCUMENTS_STAGE/procedures/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Upload de la réglementation anonymisée
PUT file://unstructured_docs/terranex_legal/reglementation_cre/* @TERRANEX_DOCUMENTS_STAGE/reglementation/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Upload des documents techniques anonymisés
PUT file://unstructured_docs/terranex_legal/documents_techniques/* @TERRANEX_DOCUMENTS_STAGE/documents_techniques/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- ========================================================================
-- ÉTAPE 2 : VÉRIFIER L'UPLOAD
-- ========================================================================

-- Compter les fichiers uploadés par catégorie
SELECT 'Contrats uploadés' AS categorie, COUNT(*) AS nb_fichiers
FROM (LIST @TERRANEX_DOCUMENTS_STAGE/contrats/)
UNION ALL
SELECT 'Procédures uploadées' AS categorie, COUNT(*) AS nb_fichiers  
FROM (LIST @TERRANEX_DOCUMENTS_STAGE/procedures/)
UNION ALL
SELECT 'Réglementation uploadée' AS categorie, COUNT(*) AS nb_fichiers
FROM (LIST @TERRANEX_DOCUMENTS_STAGE/reglementation/)
UNION ALL
SELECT 'Documentation technique uploadée' AS categorie, COUNT(*) AS nb_fichiers
FROM (LIST @TERRANEX_DOCUMENTS_STAGE/documents_techniques/);

-- ========================================================================
-- ÉTAPE 3 : SUPPRIMER L'ANCIEN STAGE NATRAN
-- ========================================================================

DROP STAGE IF EXISTS NATRAN_DOCUMENTS_STAGE;

-- ========================================================================
-- ÉTAPE 4 : METTRE À JOUR LA TABLE PARSED_CONTENT AVEC LES NOUVEAUX CHEMINS
-- ========================================================================

-- Mettre à jour tous les chemins pour pointer vers le nouveau stage
UPDATE TERRANEX_PARSED_CONTENT 
SET 
    file_url = REPLACE(file_url, 'natran_documents_stage', 'terranex_documents_stage'),
    relative_path = REPLACE(relative_path, 'natran_documents_stage', 'terranex_documents_stage')
WHERE 
    file_url LIKE '%natran_documents_stage%' 
    OR relative_path LIKE '%natran_documents_stage%';

-- Vérifier la mise à jour
SELECT 
    'RÉSULTAT FINAL' AS statut,
    COUNT(*) AS total_documents,
    COUNT(DISTINCT document_type) AS types_documents
FROM TERRANEX_PARSED_CONTENT;

SELECT 'Documents Terranex anonymisés et re-uploadés avec succès !' AS message;






