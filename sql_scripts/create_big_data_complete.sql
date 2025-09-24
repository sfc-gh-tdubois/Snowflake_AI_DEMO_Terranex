-- ========================================================================
-- CRÉATION COMPLÈTE TERRANEX AVEC GROS VOLUMES
-- Propriétaire: SF_Intelligence_Demo
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- 1. TABLES DE DIMENSION AVEC GROS VOLUMES
-- ========================================================================

-- RESEAU_DIM (100 postes)
CREATE OR REPLACE TABLE RESEAU_DIM (
    ID_POSTE_RESEAU INT PRIMARY KEY,
    NOM_POSTE_INJECTION VARCHAR(100),
    TYPE_POSTE VARCHAR(30),
    ZONE_GEOGRAPHIQUE_RESEAU VARCHAR(50),
    NIVEAU_PRESSION_BAR DECIMAL(5,2),
    CAPACITE_INJECTION_MAX_NM3_H DECIMAL(10,2),
    STATUT_OPERATIONNEL VARCHAR(20)
);

INSERT INTO RESEAU_DIM 
SELECT 
    ROW_NUMBER() OVER (ORDER BY SEQ4()) AS id_poste_reseau,
    'Poste Injection ' || 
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
    END || ' ' || ROW_NUMBER() OVER (ORDER BY SEQ4()) AS nom_poste_injection,
    CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 2)
        WHEN 0 THEN 'INJECTION_MP'
        WHEN 1 THEN 'INJECTION_HP'
    END AS type_poste,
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
    END AS zone_geographique_reseau,
    CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 2)
        WHEN 0 THEN 40.0
        WHEN 1 THEN 67.0
    END AS niveau_pression_bar,
    1000.0 + (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 1500) AS capacite_injection_max_nm3_h,
    CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 10)
        WHEN 0 THEN 'MAINTENANCE'
        WHEN 1 THEN 'ARRET'
        ELSE 'ACTIF'
    END AS statut_operationnel
FROM TABLE(GENERATOR(ROWCOUNT => 100));

-- QUALITE_DIM (500 analyses)
CREATE OR REPLACE TABLE QUALITE_DIM (
    ID_ANALYSE_QUALITE INT PRIMARY KEY,
    PCS_KWH_M3 DECIMAL(8,4),
    WOBBE_INDEX DECIMAL(8,4),
    TENEUR_H2S_PPM DECIMAL(8,2),
    TENEUR_CO2_POURCENTAGE DECIMAL(5,2),
    STATUT_CONFORMITE VARCHAR(20),
    LABORATOIRE_ANALYSE VARCHAR(50),
    METHODE_ANALYSE VARCHAR(50)
);

INSERT INTO QUALITE_DIM 
SELECT 
    ROW_NUMBER() OVER (ORDER BY SEQ4()) AS id_analyse_qualite,
    10.7 + (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 100) / 1000.0 AS pcs_kwh_m3,
    13.4 + (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 100) / 1000.0 AS wobbe_index,
    5.0 + (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 50) / 10.0 AS teneur_h2s_ppm,
    1.0 + (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 20) / 10.0 AS teneur_co2_pourcentage,
    CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 10)
        WHEN 0 THEN 'Non-Conforme'
        ELSE 'Conforme'
    END AS statut_conformite,
    CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 5) + 1
        WHEN 1 THEN 'Laboratoire Terranex Central'
        WHEN 2 THEN 'Laboratoire Régional Nord'
        WHEN 3 THEN 'Laboratoire Régional Sud'
        WHEN 4 THEN 'Laboratoire Régional Est'
        WHEN 5 THEN 'Laboratoire Régional Ouest'
    END AS laboratoire_analyse,
    CASE (ROW_NUMBER() OVER (ORDER BY SEQ4()) % 3)
        WHEN 0 THEN 'Chromatographie'
        WHEN 1 THEN 'Spectroscopie'
        WHEN 2 THEN 'Analyse en ligne'
    END AS methode_analyse
FROM TABLE(GENERATOR(ROWCOUNT => 500));

SELECT 'Tables créées - Sites:', (SELECT COUNT(*) FROM SITE_DIM), 
       'Dates:', (SELECT COUNT(*) FROM TEMPS_DIM),
       'Postes:', (SELECT COUNT(*) FROM RESEAU_DIM),
       'Analyses:', (SELECT COUNT(*) FROM QUALITE_DIM);


