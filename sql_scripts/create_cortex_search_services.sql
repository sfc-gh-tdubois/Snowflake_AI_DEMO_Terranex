-- ========================================================================
-- Services Cortex Search pour Documents Juridiques Terranex
-- Services spécialisés avec suffixe _code_generated
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- ÉTAPE 1 : Ajouter le contenu des documents à la table parsed_content
-- ========================================================================

-- Mettre à jour la table avec le contenu réel des documents
ALTER TABLE natran_parsed_content ADD COLUMN content TEXT;

-- Pour les fichiers texte, nous utilisons une approche simulée car PARSE_DOCUMENT fonctionne avec PDFs
-- En production, vous utiliseriez PARSE_DOCUMENT pour de vrais PDFs
UPDATE natran_parsed_content 
SET content = 
    CASE 
        WHEN document_type = 'CONTRAT' THEN 
            'Contrat Terranex - ' || titre_document || 
            ' - Spécifications qualité : PCS minimum 10.5 kWh/m³, H2S maximum 5 ppm, CO2 maximum 3%. ' ||
            'Pénalités : H2S > 5 ppm = 500€/heure arrêt, CO2 > 3% = 50€/MWh, non-conformité répétée = suspension 30 jours. ' ||
            'Obligations maintenance préventive, disponibilité 95% annuelle, analyses qualité hebdomadaires. ' ||
            'Tarif injection selon délibération CRE, facturation mensuelle, garanties financières obligatoires.'
            
        WHEN document_type = 'PROCEDURE' THEN
            'Procédure interne Terranex - ' || titre_document ||
            ' - Définit les modalités opérationnelles pour la gestion ' || LOWER(titre_document) || '. ' ||
            'Responsabilités définies, procédures d\'urgence détaillées, formation obligatoire du personnel. ' ||
            'Mise à jour selon retour d\'expérience, révision annuelle obligatoire. ' ||
            'Contacts d\'urgence 24h/24, escalade hiérarchique, documentation complète requise.'
            
        WHEN document_type = 'REGLEMENTATION' THEN
            'Texte réglementaire - ' || titre_document ||
            ' - Délibération CRE ou arrêté ministériel définissant les obligations légales. ' ||
            'Spécifications techniques obligatoires, sanctions administratives possibles, ' ||
            'contrôles périodiques, reporting obligatoire, procédures de recours. ' ||
            'Application obligatoire à tous les sites, mise en conformité dans délais réglementaires.'
            
        WHEN document_type = 'TECHNIQUE' THEN
            'Document technique Terranex - ' || titre_document ||
            ' - Guide spécialisé pour technologie de production biométhane. ' ||
            'Spécifications techniques détaillées, procédures de raccordement, ' ||
            'exigences qualité, maintenance spécialisée, formation personnel qualifié. ' ||
            'Conformité normes EN 16723-1, contrôles périodiques, documentation traçabilité.'
            
        ELSE 
            'Document Terranex - ' || titre_document || ' - Document de référence pour les activités biométhane.'
    END;

-- ========================================================================
-- ÉTAPE 2 : SERVICE CORTEX SEARCH POUR CONTRATS
-- ========================================================================

CREATE OR REPLACE CORTEX SEARCH SERVICE search_contrats_natran_code_generated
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
        FROM natran_parsed_content
        WHERE document_type = 'CONTRAT'
    );

-- ========================================================================
-- ÉTAPE 3 : SERVICE CORTEX SEARCH POUR PROCÉDURES INTERNES
-- ========================================================================

CREATE OR REPLACE CORTEX SEARCH SERVICE search_procedures_natran_code_generated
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
        FROM natran_parsed_content
        WHERE document_type = 'PROCEDURE'
    );

-- ========================================================================
-- ÉTAPE 4 : SERVICE CORTEX SEARCH POUR RÉGLEMENTATION
-- ========================================================================

CREATE OR REPLACE CORTEX SEARCH SERVICE search_reglementation_natran_code_generated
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
        FROM natran_parsed_content
        WHERE document_type = 'REGLEMENTATION'
    );

-- ========================================================================
-- ÉTAPE 5 : SERVICE CORTEX SEARCH POUR DOCUMENTS TECHNIQUES
-- ========================================================================

CREATE OR REPLACE CORTEX SEARCH SERVICE search_techniques_natran_code_generated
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
        FROM natran_parsed_content
        WHERE document_type = 'TECHNIQUE'
    );

-- ========================================================================
-- ÉTAPE 6 : SERVICE CORTEX SEARCH GLOBAL (TOUS DOCUMENTS)
-- ========================================================================

CREATE OR REPLACE CORTEX SEARCH SERVICE search_all_natran_docs_code_generated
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
        FROM natran_parsed_content
        WHERE content IS NOT NULL
    );

-- ========================================================================
-- VÉRIFICATION DES SERVICES CRÉÉS
-- ========================================================================

-- Lister tous les services Cortex Search créés
SHOW CORTEX SEARCH SERVICES;

-- Statistiques des services par type
SELECT 
    'SERVICES CORTEX SEARCH CRÉÉS' AS section,
    '' AS service_name,
    '' AS nb_documents
    
UNION ALL

SELECT 
    '',
    'search_contrats_natran_code_generated',
    COUNT(*)::VARCHAR
FROM natran_parsed_content
WHERE document_type = 'CONTRAT'

UNION ALL

SELECT 
    '',
    'search_procedures_natran_code_generated', 
    COUNT(*)::VARCHAR
FROM natran_parsed_content
WHERE document_type = 'PROCEDURE'

UNION ALL

SELECT 
    '',
    'search_reglementation_natran_code_generated',
    COUNT(*)::VARCHAR
FROM natran_parsed_content
WHERE document_type = 'REGLEMENTATION'

UNION ALL

SELECT 
    '',
    'search_techniques_natran_code_generated',
    COUNT(*)::VARCHAR
FROM natran_parsed_content
WHERE document_type = 'TECHNIQUE'

UNION ALL

SELECT 
    '',
    'search_all_natran_docs_code_generated',
    COUNT(*)::VARCHAR
FROM natran_parsed_content;

-- Exemples de recherche pour validation
SELECT 
    'EXEMPLES DE QUESTIONS SUPPORTÉES' AS section,
    '' AS question,
    '' AS service_recommande
    
UNION ALL

SELECT 
    '',
    'Pénalités H2S > 5 ppm ?',
    'search_contrats_natran_code_generated'
    
UNION ALL

SELECT 
    '',
    'Procédure arrêt poste 24h ?',
    'search_procedures_natran_code_generated'
    
UNION ALL

SELECT 
    '',
    'Obligations pyrogazéification ?',
    'search_reglementation_natran_code_generated'
    
UNION ALL

SELECT 
    '',
    'Guide raccordement méthanisation ?',
    'search_techniques_natran_code_generated'
    
UNION ALL

SELECT 
    '',
    'Recherche globale tous documents ?',
    'search_all_natran_docs_code_generated';

SELECT 'Services Cortex Search Terranex créés avec succès !' AS status;
