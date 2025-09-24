-- ========================================================================
-- RESTAURATION COMPLÈTE DES TABLES TERRANEX BIOMÉTHANE
-- Recréation des tables de dimension et de fait pour la production de biométhane
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- DIMENSIONS TERRANEX
-- ========================================================================

-- Table des sites de production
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

-- Table temporelle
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

-- Table des postes réseau
CREATE OR REPLACE TABLE RESEAU_DIM (
    ID_POSTE_RESEAU INT PRIMARY KEY,
    NOM_POSTE_INJECTION VARCHAR(100),
    TYPE_POSTE VARCHAR(30),
    ZONE_GEOGRAPHIQUE_RESEAU VARCHAR(50),
    NIVEAU_PRESSION_BAR DECIMAL(5,2),
    CAPACITE_INJECTION_MAX_NM3_H DECIMAL(10,2),
    STATUT_OPERATIONNEL VARCHAR(20)
);

-- Table qualité du gaz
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

-- ========================================================================
-- TABLE DE FAIT PRINCIPALE
-- ========================================================================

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
    STATUT_INJECTION VARCHAR(20),
    FOREIGN KEY (ID_SITE) REFERENCES SITE_DIM(ID_SITE),
    FOREIGN KEY (ID_TEMPS) REFERENCES TEMPS_DIM(ID_TEMPS),
    FOREIGN KEY (ID_POSTE_RESEAU) REFERENCES RESEAU_DIM(ID_POSTE_RESEAU),
    FOREIGN KEY (ID_ANALYSE_QUALITE) REFERENCES QUALITE_DIM(ID_ANALYSE_QUALITE)
);

-- ========================================================================
-- INSERTION DES DONNÉES DE DÉMONSTRATION
-- ========================================================================

-- Sites de production Terranex
INSERT INTO SITE_DIM VALUES
(1, 'Site Terranex Normandie', 'Normandie', '14', 'Méthanisation Liquide', 'Déchets organiques municipaux', 'Terranex Normandie SAS', 120.5, 'ACTIF', '2022-03-15'),
(2, 'Site Terranex Bretagne', 'Bretagne', '35', 'Méthanisation Sèche', 'Résidus agricoles', 'Terranex Bretagne SARL', 95.8, 'ACTIF', '2021-11-20'),
(3, 'Site Terranex Occitanie', 'Occitanie', '31', 'Pyrogazéification', 'Biomasse forestière', 'Terranex Sud SA', 180.2, 'ACTIF', '2023-01-10'),
(4, 'Site Terranex Auvergne', 'Auvergne-Rhône-Alpes', '63', 'Gazéification Plasma', 'Déchets industriels', 'Terranex Auvergne SAS', 145.0, 'MAINTENANCE', '2022-08-05'),
(5, 'Site Terranex Grand Est', 'Grand Est', '67', 'Méthanisation Liquide', 'Boues de station d\'épuration', 'Terranex Est SARL', 110.3, 'ACTIF', '2023-05-12'),
(6, 'Site Terranex Hauts-de-France', 'Hauts-de-France', '59', 'Méthanisation Sèche', 'Déchets agroalimentaires', 'Terranex Nord SA', 88.7, 'ACTIF', '2022-12-01'),
(7, 'Site Terranex Nouvelle-Aquitaine', 'Nouvelle-Aquitaine', '33', 'Pyrogazéification', 'Résidus de cultures', 'Terranex Aquitaine SAS', 165.4, 'ACTIF', '2023-03-20'),
(8, 'Site Terranex Provence', 'Provence-Alpes-Côte d\'Azur', '13', 'Gazéification Plasma', 'Déchets verts urbains', 'Terranex Méditerranée SARL', 125.9, 'ACTIF', '2022-06-18');

-- Données temporelles (2024-2025)
INSERT INTO TEMPS_DIM VALUES
(20240101, '2024-01-01', 2024, 1, 1, 'Janvier', 1, 'Lundi', true, 'Jour de l\'An'),
(20240102, '2024-01-02', 2024, 1, 1, 'Janvier', 1, 'Mardi', false, null),
(20240103, '2024-01-03', 2024, 1, 1, 'Janvier', 1, 'Mercredi', false, null),
(20240201, '2024-02-01', 2024, 1, 2, 'Février', 5, 'Jeudi', false, null),
(20240301, '2024-03-01', 2024, 1, 3, 'Mars', 9, 'Vendredi', false, null),
(20240401, '2024-04-01', 2024, 2, 4, 'Avril', 14, 'Lundi', false, null),
(20240501, '2024-05-01', 2024, 2, 5, 'Mai', 18, 'Mercredi', true, 'Fête du Travail'),
(20240601, '2024-06-01', 2024, 2, 6, 'Juin', 22, 'Samedi', false, null),
(20240701, '2024-07-01', 2024, 3, 7, 'Juillet', 27, 'Lundi', false, null),
(20240714, '2024-07-14', 2024, 3, 7, 'Juillet', 28, 'Dimanche', true, 'Fête Nationale'),
(20240801, '2024-08-01', 2024, 3, 8, 'Août', 31, 'Jeudi', false, null),
(20240901, '2024-09-01', 2024, 3, 9, 'Septembre', 35, 'Dimanche', false, null),
(20241001, '2024-10-01', 2024, 4, 10, 'Octobre', 40, 'Mardi', false, null),
(20241101, '2024-11-01', 2024, 4, 11, 'Novembre', 44, 'Vendredi', true, 'Toussaint'),
(20241201, '2024-12-01', 2024, 4, 12, 'Décembre', 48, 'Dimanche', false, null),
(20241225, '2024-12-25', 2024, 4, 12, 'Décembre', 52, 'Mercredi', true, 'Noël'),
(20250101, '2025-01-01', 2025, 1, 1, 'Janvier', 1, 'Mercredi', true, 'Jour de l\'An'),
(20250201, '2025-02-01', 2025, 1, 2, 'Février', 5, 'Samedi', false, null),
(20250301, '2025-03-01', 2025, 1, 3, 'Mars', 9, 'Samedi', false, null),
(20250401, '2025-04-01', 2025, 2, 4, 'Avril', 14, 'Mardi', false, null);

-- Postes réseau
INSERT INTO RESEAU_DIM VALUES
(1, 'Poste Injection Caen MP', 'INJECTION_MP', 'Normandie', 40.0, 1500.0, 'ACTIF'),
(2, 'Poste Injection Rennes MP', 'INJECTION_MP', 'Bretagne', 40.0, 1200.0, 'ACTIF'),
(3, 'Poste Injection Toulouse HP', 'INJECTION_HP', 'Occitanie', 67.0, 2200.0, 'ACTIF'),
(4, 'Poste Injection Clermont HP', 'INJECTION_HP', 'Auvergne', 67.0, 1800.0, 'MAINTENANCE'),
(5, 'Poste Injection Strasbourg MP', 'INJECTION_MP', 'Grand Est', 40.0, 1350.0, 'ACTIF'),
(6, 'Poste Injection Lille MP', 'INJECTION_MP', 'Hauts-de-France', 40.0, 1100.0, 'ACTIF'),
(7, 'Poste Injection Bordeaux HP', 'INJECTION_HP', 'Nouvelle-Aquitaine', 67.0, 2000.0, 'ACTIF'),
(8, 'Poste Injection Marseille HP', 'INJECTION_HP', 'PACA', 67.0, 1600.0, 'ACTIF');

-- Analyses qualité
INSERT INTO QUALITE_DIM VALUES
(1, 10.85, 13.45, 8.2, 1.8, 'Conforme', 'Laboratoire Terranex Central', 'Chromatographie'),
(2, 10.92, 13.52, 7.5, 1.5, 'Conforme', 'Laboratoire Terranex Central', 'Chromatographie'),
(3, 10.78, 13.38, 9.1, 2.2, 'Non-Conforme', 'Laboratoire Régional Sud', 'Spectroscopie'),
(4, 10.88, 13.48, 8.0, 1.7, 'Conforme', 'Laboratoire Terranex Central', 'Chromatographie'),
(5, 10.95, 13.55, 7.8, 1.4, 'Conforme', 'Laboratoire Régional Est', 'Chromatographie'),
(6, 10.82, 13.42, 8.5, 1.9, 'Conforme', 'Laboratoire Terranex Central', 'Spectroscopie'),
(7, 10.90, 13.50, 7.2, 1.6, 'Conforme', 'Laboratoire Régional Sud-Ouest', 'Chromatographie'),
(8, 10.87, 13.47, 8.3, 1.8, 'Conforme', 'Laboratoire Régional Sud', 'Spectroscopie');

-- Données d'injection (échantillon pour 2024)
INSERT INTO INJECTION_FACT VALUES
-- Janvier 2024
(1, 1, 20240101, 1, 1, 85.4, 7850.2, 327.1, 39.8, 15.2, 1440, 'COMPLETE'),
(2, 2, 20240101, 2, 2, 72.1, 6590.5, 274.6, 39.5, 16.1, 1440, 'COMPLETE'),
(3, 3, 20240101, 3, 3, 142.8, 12980.7, 540.9, 66.2, 18.5, 1440, 'PARTIEL'),
(4, 5, 20240101, 5, 5, 78.9, 7245.3, 301.9, 39.7, 14.8, 1440, 'COMPLETE'),
-- Février 2024
(5, 1, 20240201, 1, 1, 88.2, 8120.4, 338.3, 40.1, 12.5, 1440, 'COMPLETE'),
(6, 2, 20240201, 2, 2, 75.6, 6890.8, 287.1, 39.8, 13.2, 1440, 'COMPLETE'),
(7, 6, 20240201, 6, 6, 65.3, 5985.7, 249.4, 39.3, 14.7, 1440, 'COMPLETE'),
(8, 7, 20240201, 7, 7, 128.7, 11720.5, 488.4, 66.8, 16.9, 1440, 'COMPLETE'),
-- Mars 2024
(9, 3, 20240301, 3, 3, 155.2, 14108.9, 587.9, 67.1, 19.2, 1440, 'COMPLETE'),
(10, 8, 20240301, 8, 8, 98.4, 8950.2, 372.9, 66.5, 17.3, 1440, 'COMPLETE'),
(11, 1, 20240301, 1, 1, 92.1, 8456.8, 352.4, 40.2, 16.8, 1440, 'COMPLETE'),
(12, 5, 20240301, 5, 5, 82.7, 7589.3, 316.2, 39.9, 15.5, 1440, 'COMPLETE'),
-- Avril 2024
(13, 2, 20240401, 2, 2, 79.8, 7290.5, 303.8, 39.6, 18.1, 1440, 'COMPLETE'),
(14, 6, 20240401, 6, 6, 69.2, 6340.8, 264.2, 39.4, 17.9, 1440, 'COMPLETE'),
(15, 7, 20240401, 7, 7, 135.6, 12348.7, 514.5, 67.0, 20.1, 1440, 'COMPLETE'),
(16, 8, 20240401, 8, 8, 102.3, 9305.4, 387.7, 66.7, 19.5, 1440, 'COMPLETE'),
-- Mai 2024 (avec jour férié)
(17, 1, 20240501, 1, 1, 0.0, 0.0, 0.0, 0.0, 0.0, 0, 'ARRET_FERIE'),
(18, 3, 20240501, 3, 3, 148.9, 13535.2, 563.9, 66.9, 22.3, 1440, 'COMPLETE'),
(19, 5, 20240501, 5, 5, 85.4, 7834.6, 326.4, 40.0, 21.7, 1440, 'COMPLETE'),
(20, 8, 20240501, 8, 8, 105.7, 9615.8, 400.7, 66.8, 22.1, 1440, 'COMPLETE');

-- Vérification des données
SELECT 'Tables Terranex créées avec succès!' AS status;
SELECT 'Sites:', COUNT(*) FROM SITE_DIM
UNION ALL
SELECT 'Dates:', COUNT(*) FROM TEMPS_DIM
UNION ALL
SELECT 'Postes réseau:', COUNT(*) FROM RESEAU_DIM
UNION ALL
SELECT 'Analyses qualité:', COUNT(*) FROM QUALITE_DIM
UNION ALL
SELECT 'Injections:', COUNT(*) FROM INJECTION_FACT;


