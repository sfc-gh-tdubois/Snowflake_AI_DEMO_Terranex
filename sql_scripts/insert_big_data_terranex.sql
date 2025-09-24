-- ========================================================================
-- INSERTION DE GROS VOLUMES DE DONNÉES TERRANEX
-- 50 sites, 1000 dates, 100 postes, 500 analyses, 50,000 injections
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- 1. SITES DE PRODUCTION (50 sites)
-- ========================================================================

-- Génération de 50 sites Terranex répartis sur toute la France
INSERT INTO SITE_DIM 
WITH site_generator AS (
    SELECT 
        ROW_NUMBER() OVER (ORDER BY SEQ4()) AS id_site,
        'Site Terranex ' || 
        CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 13) + 1
            WHEN 1 THEN 'Normandie ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 2 THEN 'Bretagne ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 3 THEN 'Occitanie ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 4 THEN 'Auvergne ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 5 THEN 'Grand Est ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 6 THEN 'Hauts-de-France ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 7 THEN 'Nouvelle-Aquitaine ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 8 THEN 'Provence ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 9 THEN 'Île-de-France ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 10 THEN 'Centre-Val de Loire ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 11 THEN 'Bourgogne ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 12 THEN 'Pays de la Loire ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
            WHEN 13 THEN 'Corse ' || (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4 + 1)
        END AS nom_site,
        CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 13) + 1
            WHEN 1 THEN 'Normandie'
            WHEN 2 THEN 'Bretagne'
            WHEN 3 THEN 'Occitanie'
            WHEN 4 THEN 'Auvergne-Rhône-Alpes'
            WHEN 5 THEN 'Grand Est'
            WHEN 6 THEN 'Hauts-de-France'
            WHEN 7 THEN 'Nouvelle-Aquitaine'
            WHEN 8 THEN 'Provence-Alpes-Côte d\'Azur'
            WHEN 9 THEN 'Île-de-France'
            WHEN 10 THEN 'Centre-Val de Loire'
            WHEN 11 THEN 'Bourgogne-Franche-Comté'
            WHEN 12 THEN 'Pays de la Loire'
            WHEN 13 THEN 'Corse'
        END AS region,
        CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 13) + 1
            WHEN 1 THEN '14'
            WHEN 2 THEN '35'
            WHEN 3 THEN '31'
            WHEN 4 THEN '63'
            WHEN 5 THEN '67'
            WHEN 6 THEN '59'
            WHEN 7 THEN '33'
            WHEN 8 THEN '13'
            WHEN 9 THEN '75'
            WHEN 10 THEN '45'
            WHEN 11 THEN '21'
            WHEN 12 THEN '44'
            WHEN 13 THEN '2A'
        END AS departement,
        CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 4) + 1
            WHEN 1 THEN 'Méthanisation Liquide'
            WHEN 2 THEN 'Méthanisation Sèche'
            WHEN 3 THEN 'Pyrogazéification'
            WHEN 4 THEN 'Gazéification Plasma'
        END AS technologie_production,
        CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 5) + 1
            WHEN 1 THEN 'Déchets organiques municipaux'
            WHEN 2 THEN 'Résidus agricoles'
            WHEN 3 THEN 'Biomasse forestière'
            WHEN 4 THEN 'Déchets industriels'
            WHEN 5 THEN 'Boues de station d\'épuration'
        END AS type_intrants,
        'Terranex ' || 
        CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 13) + 1
            WHEN 1 THEN 'Normandie'
            WHEN 2 THEN 'Bretagne'
            WHEN 3 THEN 'Occitanie'
            WHEN 4 THEN 'Auvergne'
            WHEN 5 THEN 'Grand Est'
            WHEN 6 THEN 'Hauts-de-France'
            WHEN 7 THEN 'Nouvelle-Aquitaine'
            WHEN 8 THEN 'Provence'
            WHEN 9 THEN 'Île-de-France'
            WHEN 10 THEN 'Centre'
            WHEN 11 THEN 'Bourgogne'
            WHEN 12 THEN 'Pays de Loire'
            WHEN 13 THEN 'Corse'
        END || ' SAS' AS nom_producteur,
        80.0 + (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 120) AS capacite_nominale_mwh_jour,
        CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 10)
            WHEN 0 THEN 'MAINTENANCE'
            WHEN 1 THEN 'ARRET'
            ELSE 'ACTIF'
        END AS statut_operationnel,
        DATEADD(day, -(ROW_NUMBER() OVER (ORDER BY SEQ4()) % 1000), '2024-01-01') AS date_mise_service
    FROM TABLE(GENERATOR(ROWCOUNT => 50))
)
SELECT * FROM site_generator;

SELECT 'Sites insérés:', COUNT(*) FROM SITE_DIM;


