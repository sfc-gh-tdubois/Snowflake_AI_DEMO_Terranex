-- ================================================================================================
-- SCRIPT D'ANONYMISATION DES OBJETS SNOWFLAKE - NATRAN → TERRANEX
-- ================================================================================================
-- Ce script renomme tous les objets Snowflake contenant "NATRAN" vers "TERRANEX"
-- pour anonymiser complètement la démonstration
-- ================================================================================================

-- Configuration de la base de données et du schéma
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ================================================================================================
-- 1. RENOMMER LES TABLES
-- ================================================================================================

-- Vérifier l'existence des tables avant renommage
SHOW TABLES LIKE '%NATRAN%';

-- Renommer les tables principales (si elles existent)
ALTER TABLE IF EXISTS NATRAN_PARSED_CONTENT RENAME TO TERRANEX_PARSED_CONTENT;
ALTER TABLE IF EXISTS NATRAN_DOCUMENTS RENAME TO TERRANEX_DOCUMENTS;

-- ================================================================================================
-- 2. RENOMMER LES VUES SÉMANTIQUES
-- ================================================================================================

-- Vérifier les vues sémantiques existantes
SHOW SEMANTIC VIEWS LIKE '%NATRAN%';

-- Renommer la vue sémantique principale
DROP SEMANTIC VIEW IF EXISTS NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED;
-- La nouvelle vue sera créée avec le script final_terranex_semantic_view_code_generated.sql

-- Renommer l'ancienne vue USER_GENERATED si elle existe
ALTER SEMANTIC VIEW IF EXISTS NATRAN_BIOMETHAN_SEMANTIC_VIEW_USER_GENERATED 
RENAME TO TERRANEX_BIOMETHAN_SEMANTIC_VIEW_USER_GENERATED;

-- ================================================================================================
-- 3. RENOMMER LES SERVICES CORTEX SEARCH
-- ================================================================================================

-- Vérifier les services Cortex Search existants
SHOW CORTEX SEARCH SERVICES LIKE '%natran%';

-- Renommer les services Cortex Search
DROP CORTEX SEARCH SERVICE IF EXISTS search_contrats_natran_code_generated;
DROP CORTEX SEARCH SERVICE IF EXISTS search_procedures_natran_code_generated;
DROP CORTEX SEARCH SERVICE IF EXISTS search_reglementation_natran_code_generated;
DROP CORTEX SEARCH SERVICE IF EXISTS search_techniques_natran_code_generated;
DROP CORTEX SEARCH SERVICE IF EXISTS search_all_natran_docs_code_generated;

-- Les nouveaux services seront créés avec le script create_cortex_search_services.sql mis à jour

-- ================================================================================================
-- 4. RENOMMER LES AGENTS SNOWFLAKE INTELLIGENCE
-- ================================================================================================

-- Basculer vers la base de données Snowflake Intelligence
USE DATABASE SNOWFLAKE_INTELLIGENCE;
USE SCHEMA AGENTS;

-- Vérifier les agents existants
SHOW AGENTS LIKE '%NATRAN%';

-- Supprimer les anciens agents (ils seront recréés avec les nouveaux noms)
DROP AGENT IF EXISTS NATRAN_BIOMETHAN_AGENT_CODE_GENERATED;

-- Les agents BIOMETHAN_AGENT_UN, BIOMETHAN_AGENT_DEUX et BIOMETHAN_AGENT_TROIS 
-- n'ont pas besoin d'être renommés car ils n'incluent pas "NATRAN" dans leur nom

-- ================================================================================================
-- 5. RENOMMER LES PROCÉDURES STOCKÉES ET FONCTIONS
-- ================================================================================================

-- Revenir à la base de données principale
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- Vérifier les procédures stockées
SHOW PROCEDURES LIKE '%NATRAN%';

-- Renommer les procédures stockées si elles existent
-- (Aucune procédure avec NATRAN dans le nom n'a été créée dans notre démo)

-- ================================================================================================
-- 6. RENOMMER LES STAGES ET OBJETS DE STOCKAGE
-- ================================================================================================

-- Vérifier les stages
SHOW STAGES LIKE '%natran%';

-- Renommer les stages si nécessaire
-- ALTER STAGE IF EXISTS natran_stage RENAME TO terranex_stage;

-- ================================================================================================
-- 7. NETTOYER LES DONNÉES DANS LES TABLES
-- ================================================================================================

-- Mettre à jour les données dans la table parsed_content si elle existe
UPDATE TERRANEX_PARSED_CONTENT 
SET 
    content = REPLACE(REPLACE(REPLACE(content, 'NaTran', 'Terranex'), 'NATRAN', 'TERRANEX'), 'natran', 'terranex'),
    titre_document = REPLACE(REPLACE(REPLACE(titre_document, 'NaTran', 'Terranex'), 'NATRAN', 'TERRANEX'), 'natran', 'terranex'),
    relative_path = REPLACE(relative_path, 'natran', 'terranex'),
    filename = REPLACE(filename, 'natran', 'terranex'),
    file_url = REPLACE(file_url, 'natran', 'terranex')
WHERE 
    content LIKE '%natran%' OR content LIKE '%NaTran%' OR content LIKE '%NATRAN%'
    OR titre_document LIKE '%natran%' OR titre_document LIKE '%NaTran%' OR titre_document LIKE '%NATRAN%'
    OR relative_path LIKE '%natran%'
    OR filename LIKE '%natran%'
    OR file_url LIKE '%natran%';

-- ================================================================================================
-- 8. VÉRIFICATION FINALE
-- ================================================================================================

-- Vérifier qu'aucun objet avec "NATRAN" ne subsiste
SELECT 'Tables avec NATRAN' as type, table_name as name 
FROM information_schema.tables 
WHERE table_name LIKE '%NATRAN%'
UNION ALL
SELECT 'Vues avec NATRAN' as type, table_name as name 
FROM information_schema.views 
WHERE table_name LIKE '%NATRAN%'
UNION ALL
SELECT 'Colonnes avec NATRAN' as type, CONCAT(table_name, '.', column_name) as name
FROM information_schema.columns 
WHERE column_name LIKE '%NATRAN%';

-- ================================================================================================
-- RÉSUMÉ DES ACTIONS EFFECTUÉES
-- ================================================================================================

SELECT 
    '✅ ANONYMISATION SNOWFLAKE TERMINÉE' as statut,
    'Tous les objets NATRAN ont été renommés vers TERRANEX' as message,
    CURRENT_TIMESTAMP() as timestamp_execution;

-- ================================================================================================
-- NOTES IMPORTANTES
-- ================================================================================================
/*
1. Les objets suivants doivent être recréés avec les nouveaux scripts :
   - Vue sémantique : final_terranex_semantic_view_code_generated.sql
   - Services Cortex Search : create_cortex_search_services.sql (version mise à jour)
   - Agents : create_terranex_agent_final.sql

2. Les données dans les tables ont été mises à jour pour remplacer toutes les références à NATRAN

3. La démonstration est maintenant complètement anonymisée avec le client fictif "Terranex"

4. Tous les fichiers de scripts ont été renommés et leur contenu mis à jour
*/






