-- Script pour générer un grand volume de données d'injection
-- Nous allons créer des données pour 2024 et 2025 (jusqu'à septembre)

USE SCHEMA SF_AI_DEMO.DEMO_SCHEMA;

-- Générer des données d'injection pour chaque site actif et chaque jour
-- avec des variations réalistes basées sur les capacités

INSERT INTO INJECTION_FACT (
    id_injection,
    id_site, 
    id_temps,
    id_poste_reseau,
    id_analyse_qualite,
    volume_injecte_m3,
    energie_injectee_mwh,
    debit_moyen_m3_h,
    pression_injection_bar,
    temperature_gaz_celsius,
    statut_injection
)
SELECT 
    -- ID unique basé sur site, date et séquence
    (s.id_site * 1000000) + t.id_temps + (UNIFORM(1, 99, RANDOM()) * 100) as id_injection,
    
    s.id_site,
    t.id_temps,
    
    -- Associer chaque site à un poste réseau de la même région (approximation)
    CASE 
        WHEN s.region = 'Hauts-de-France' THEN UNIFORM(1001, 1003, RANDOM())
        WHEN s.region = 'Grand Est' THEN UNIFORM(1004, 1006, RANDOM())
        WHEN s.region = 'Normandie' THEN UNIFORM(1007, 1008, RANDOM())
        WHEN s.region = 'Bretagne' THEN UNIFORM(1009, 1010, RANDOM())
        WHEN s.region = 'Pays de la Loire' THEN UNIFORM(1011, 1012, RANDOM())
        WHEN s.region = 'Nouvelle-Aquitaine' THEN UNIFORM(1013, 1014, RANDOM())
        WHEN s.region = 'Occitanie' THEN UNIFORM(1015, 1016, RANDOM())
        WHEN s.region = 'Auvergne-Rhône-Alpes' THEN UNIFORM(1017, 1018, RANDOM())
        WHEN s.region = 'Provence-Alpes-Côte d\'Azur' THEN UNIFORM(1019, 1020, RANDOM())
        ELSE 1025 -- Défaut vers poste Paris
    END as id_poste_reseau,
    
    -- Analyse qualité (pas toujours disponible, environ 1% des injections)
    CASE WHEN UNIFORM(1, 100, RANDOM()) <= 1 THEN UNIFORM(20250101, 20250701, RANDOM()) ELSE NULL END as id_analyse_qualite,
    
    -- Volume injecté basé sur la capacité du site avec variations réalistes
    -- Facteur d'utilisation entre 60% et 95% de la capacité nominale
    ROUND(
        s.capacite_nominale_mwh_jour * 24 * 10.8 * -- Conversion MWh vers m3 (approximation)
        (0.60 + (UNIFORM(0, 35, RANDOM()) / 100.0)) * -- Facteur d'utilisation variable
        CASE 
            -- Variations saisonnières
            WHEN t.trimestre = 'T1' THEN 1.1  -- Hiver: demande plus forte
            WHEN t.trimestre = 'T2' THEN 0.9  -- Printemps: demande modérée  
            WHEN t.trimestre = 'T3' THEN 0.8  -- Été: demande plus faible
            WHEN t.trimestre = 'T4' THEN 1.0  -- Automne: demande normale
            ELSE 1.0
        END *
        CASE 
            -- Variations hebdomadaires (moins de production le weekend)
            WHEN t.jour_de_la_semaine IN ('Samedi', 'Dimanche') THEN 0.85
            WHEN t.est_ferie = TRUE THEN 0.75  -- Jours fériés
            ELSE 1.0
        END *
        -- Aléa quotidien
        (0.90 + (UNIFORM(0, 20, RANDOM()) / 100.0)),
        3
    ) as volume_injecte_m3,
    
    -- Énergie = Volume * PCS moyen (10.85 kWh/m3 pour le biométhane)
    ROUND(
        s.capacite_nominale_mwh_jour * 
        (0.60 + (UNIFORM(0, 35, RANDOM()) / 100.0)) *
        CASE 
            WHEN t.trimestre = 'T1' THEN 1.1
            WHEN t.trimestre = 'T2' THEN 0.9
            WHEN t.trimestre = 'T3' THEN 0.8
            WHEN t.trimestre = 'T4' THEN 1.0
            ELSE 1.0
        END *
        CASE 
            WHEN t.jour_de_la_semaine IN ('Samedi', 'Dimanche') THEN 0.85
            WHEN t.est_ferie = TRUE THEN 0.75
            ELSE 1.0
        END *
        (0.90 + (UNIFORM(0, 20, RANDOM()) / 100.0)),
        6
    ) as energie_injectee_mwh,
    
    -- Débit moyen = Volume / 24h
    ROUND(
        s.capacite_nominale_mwh_jour * 24 * 10.8 * 
        (0.60 + (UNIFORM(0, 35, RANDOM()) / 100.0)) *
        CASE 
            WHEN t.trimestre = 'T1' THEN 1.1
            WHEN t.trimestre = 'T2' THEN 0.9
            WHEN t.trimestre = 'T3' THEN 0.8
            WHEN t.trimestre = 'T4' THEN 1.0
            ELSE 1.0
        END *
        CASE 
            WHEN t.jour_de_la_semaine IN ('Samedi', 'Dimanche') THEN 0.85
            WHEN t.est_ferie = TRUE THEN 0.75
            ELSE 1.0
        END *
        (0.90 + (UNIFORM(0, 20, RANDOM()) / 100.0)) / 24,
        3
    ) as debit_moyen_m3_h,
    
    -- Pression d'injection (varie selon le poste réseau)
    CASE 
        WHEN UNIFORM(1, 2, RANDOM()) = 1 THEN 40.0 + UNIFORM(-2, 3, RANDOM()) -- MP
        ELSE 67.0 + UNIFORM(-3, 5, RANDOM()) -- HP
    END as pression_injection_bar,
    
    -- Température du gaz (varie selon la saison)
    CASE 
        WHEN t.trimestre = 'T1' THEN 8 + UNIFORM(0, 8, RANDOM())   -- Hiver: 8-16°C
        WHEN t.trimestre = 'T2' THEN 15 + UNIFORM(0, 10, RANDOM()) -- Printemps: 15-25°C
        WHEN t.trimestre = 'T3' THEN 20 + UNIFORM(0, 15, RANDOM()) -- Été: 20-35°C
        WHEN t.trimestre = 'T4' THEN 12 + UNIFORM(0, 8, RANDOM())  -- Automne: 12-20°C
        ELSE 15
    END as temperature_gaz_celsius,
    
    -- Statut d'injection
    CASE 
        WHEN UNIFORM(1, 100, RANDOM()) <= 95 THEN 'NORMAL'
        WHEN UNIFORM(1, 100, RANDOM()) <= 98 THEN 'REDUIT'
        ELSE 'ARRETE'
    END as statut_injection

FROM SITE_DIM s
CROSS JOIN TEMPS_DIM t
WHERE 
    s.statut_operationnel = 'ACTIF'  -- Seulement les sites actifs
    AND t.annee IN (2024, 2025)      -- Données pour 2024 et 2025
    AND t.date_complete <= CURRENT_DATE()  -- Pas de données futures
    AND UNIFORM(1, 100, RANDOM()) <= 98    -- 98% de disponibilité (quelques arrêts)
;
