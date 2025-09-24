-- ========================================================================
-- RECONSTRUCTION COMPLÈTE TERRANEX AVEC GROS VOLUMES DE DONNÉES
-- Propriété: SF_Intelligence_Demo
-- ========================================================================

USE ROLE ACCOUNTADMIN;

-- ========================================================================
-- 1. CRÉATION DU RÔLE ET INFRASTRUCTURE
-- ========================================================================

-- Supprimer et recréer le rôle
DROP ROLE IF EXISTS SF_Intelligence_Demo;
CREATE OR REPLACE ROLE SF_Intelligence_Demo;

-- Accorder les privilèges
SET current_user_name = CURRENT_USER();
GRANT ROLE SF_Intelligence_Demo TO USER IDENTIFIER($current_user_name);
GRANT CREATE DATABASE ON ACCOUNT TO ROLE SF_Intelligence_Demo;

-- Créer un nouveau warehouse
CREATE OR REPLACE WAREHOUSE TERRANEX_DEMO_WH 
    WITH WAREHOUSE_SIZE = 'SMALL'
    AUTO_SUSPEND = 300
    AUTO_RESUME = TRUE;

GRANT USAGE ON WAREHOUSE TERRANEX_DEMO_WH TO ROLE SF_Intelligence_Demo;

-- Définir comme défaut
ALTER USER IDENTIFIER($current_user_name) SET DEFAULT_ROLE = SF_Intelligence_Demo;
ALTER USER IDENTIFIER($current_user_name) SET DEFAULT_WAREHOUSE = TERRANEX_DEMO_WH;

-- ========================================================================
-- 2. CRÉATION DE LA BASE DE DONNÉES
-- ========================================================================

USE ROLE SF_Intelligence_Demo;

CREATE OR REPLACE DATABASE SF_AI_DEMO;
USE DATABASE SF_AI_DEMO;

CREATE SCHEMA IF NOT EXISTS DEMO_SCHEMA;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- 3. TABLES TERRANEX AVEC GROS VOLUMES
-- ========================================================================

-- Table des sites de production (50 sites)
CREATE OR REPLACE TABLE SITE_DIM (
    ID_SITE INT PRIMARY KEY,
    NOM_SITE VARCHAR(100),
    REGION VARCHAR(50),
    DEPARTEMENT VARCHAR(10),
    TECHNOLOGIE_PRODUCTION VARCHAR(50),
    TYPE_INTRANTS VARCHAR(100),
    NOM_PRODUCTEUR VARCHAR(100),
    CAPACITE_NOMINALE_MWH_JOUR DECIMAL(10,2),
    STATUT_OPERATIONNEL VARCHAR(20),
    DATE_MISE_SERVICE DATE
);

-- Table temporelle (3 ans de données)
CREATE OR REPLACE TABLE TEMPS_DIM (
    ID_TEMPS INT PRIMARY KEY,
    DATE_COMPLETE DATE,
    ANNEE INT,
    TRIMESTRE INT,
    MOIS_NUMERO INT,
    MOIS_NOM VARCHAR(20),
    SEMAINE_NUMERO INT,
    JOUR_DE_LA_SEMAINE VARCHAR(20),
    EST_FERIE BOOLEAN,
    NOM_FERIE VARCHAR(50)
);

-- Table des postes réseau (100 postes)
CREATE OR REPLACE TABLE RESEAU_DIM (
    ID_POSTE_RESEAU INT PRIMARY KEY,
    NOM_POSTE_INJECTION VARCHAR(100),
    TYPE_POSTE VARCHAR(30),
    ZONE_GEOGRAPHIQUE_RESEAU VARCHAR(50),
    NIVEAU_PRESSION_BAR DECIMAL(5,2),
    CAPACITE_INJECTION_MAX_NM3_H DECIMAL(10,2),
    STATUT_OPERATIONNEL VARCHAR(20)
);

-- Table qualité du gaz (1000 analyses)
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

-- Table de fait principale (50,000 injections)
CREATE OR REPLACE TABLE INJECTION_FACT (
    ID_INJECTION INT PRIMARY KEY,
    ID_SITE INT,
    ID_TEMPS INT,
    ID_POSTE_RESEAU INT,
    ID_ANALYSE_QUALITE INT,
    ENERGIE_INJECTEE_MWH DECIMAL(10,3),
    VOLUME_INJECTE_M3 DECIMAL(12,2),
    DEBIT_MOYEN_M3_H DECIMAL(8,2),
    PRESSION_INJECTION_BAR DECIMAL(5,2),
    TEMPERATURE_GAZ_CELSIUS DECIMAL(5,2),
    DUREE_INJECTION_MINUTES INT,
    STATUT_INJECTION VARCHAR(20)
);

SELECT 'Tables créées - Insertion des gros volumes...' AS status;


