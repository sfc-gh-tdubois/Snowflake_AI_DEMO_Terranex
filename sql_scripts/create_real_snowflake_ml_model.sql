-- ========================================================================
-- CRÉATION D'UN VRAI MODÈLE ML SNOWFLAKE POUR LE MODEL REGISTRY
-- Utilisation des fonctions ML natives de Snowflake
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- ÉTAPE 1 : PRÉPARER LES DONNÉES POUR LE MODÈLE ML SNOWFLAKE
-- ========================================================================

-- Créer une vue des données d'entraînement pour le modèle FORECAST
CREATE OR REPLACE VIEW TERRANEX_ML_TRAINING_DATA AS
SELECT 
    t.date_complete as ts,
    SUM(i.energie_injectee_mwh) as target_value,
    s.region,
    s.technologie_production,
    CASE 
        WHEN EXTRACT(MONTH FROM t.date_complete) IN (12, 1, 2) THEN 'HIVER'
        WHEN EXTRACT(MONTH FROM t.date_complete) IN (3, 4, 5) THEN 'PRINTEMPS'
        WHEN EXTRACT(MONTH FROM t.date_complete) IN (6, 7, 8) THEN 'ETE'
        ELSE 'AUTOMNE'
    END as saison
FROM INJECTION_FACT i
JOIN TEMPS_DIM t ON i.id_temps = t.id_temps
JOIN SITE_DIM s ON i.id_site = s.id_site
WHERE t.date_complete >= '2020-01-01' 
  AND t.date_complete < '2025-09-01'  -- Données d'entraînement jusqu'en septembre 2025
GROUP BY t.date_complete, s.region, s.technologie_production
ORDER BY t.date_complete;

-- ========================================================================
-- ÉTAPE 2 : CRÉER LE MODÈLE ML SNOWFLAKE NATIF
-- ========================================================================

-- Créer un modèle de forecast avec les fonctions ML natives de Snowflake
CREATE OR REPLACE SNOWFLAKE.ML.FORECAST TERRANEX_BIOMETHANE_FORECAST_MODEL (
    INPUT_DATA => SYSTEM$REFERENCE('VIEW', 'TERRANEX_ML_TRAINING_DATA'),
    TIMESTAMP_COLNAME => 'TS',
    TARGET_COLNAME => 'TARGET_VALUE',
    CONFIG_OBJECT => {
        'ON_ERROR': 'SKIP',
        'PREDICTION_INTERVAL': 0.85
    }
);

-- ========================================================================
-- ÉTAPE 3 : GÉNÉRER DES PRÉDICTIONS AVEC LE MODÈLE
-- ========================================================================

-- Créer les prédictions pour les 6 prochains mois
CREATE OR REPLACE VIEW TERRANEX_ML_FORECAST_RESULTS AS
SELECT 
    ts as prediction_date,
    forecast as predicted_energie_mwh,
    lower_bound as confidence_low,
    upper_bound as confidence_high,
    EXTRACT(MONTH FROM ts) as mois_numero,
    CASE 
        WHEN EXTRACT(MONTH FROM ts) IN (12, 1, 2) THEN 'HIVER'
        WHEN EXTRACT(MONTH FROM ts) IN (3, 4, 5) THEN 'PRINTEMPS'
        WHEN EXTRACT(MONTH FROM ts) IN (6, 7, 8) THEN 'ETE'
        ELSE 'AUTOMNE'
    END as saison
FROM TABLE(TERRANEX_BIOMETHANE_FORECAST_MODEL!FORECAST(
    FORECASTING_PERIODS => 180,  -- 6 mois = ~180 jours
    CONFIG_OBJECT => {'prediction_interval': 0.85}
));

-- ========================================================================
-- ÉTAPE 4 : METTRE À JOUR LA PROCÉDURE STOCKÉE
-- ========================================================================

-- Procédure qui utilise le vrai modèle ML
CREATE OR REPLACE PROCEDURE RUN_TERRANEX_REAL_ML_PREDICTION()
RETURNS STRING
LANGUAGE SQL
AS $$
DECLARE
    result_text STRING;
    total_energie FLOAT;
    nb_predictions INT;
BEGIN
    -- Calculer les statistiques des prédictions
    SELECT 
        COUNT(*),
        SUM(predicted_energie_mwh)
    INTO nb_predictions, total_energie
    FROM TERRANEX_ML_FORECAST_RESULTS
    WHERE prediction_date >= CURRENT_DATE();
    
    -- Construire le rapport
    result_text := '🔮 PRÉVISIONS BIOMÉTHANE TERRANEX - MODÈLE ML SNOWFLAKE' || CHR(10) || CHR(10);
    result_text := result_text || '📊 RÉSUMÉ GLOBAL:' || CHR(10);
    result_text := result_text || '• Modèle: Snowflake ML FORECAST natif' || CHR(10);
    result_text := result_text || '• Prédictions générées: ' || nb_predictions || ' points' || CHR(10);
    result_text := result_text || '• Énergie totale prédite: ' || ROUND(total_energie, 0) || ' MWh' || CHR(10);
    result_text := result_text || '• Intervalles de confiance: 85%' || CHR(10);
    result_text := result_text || '• Période: 6 prochains mois' || CHR(10) || CHR(10);
    result_text := result_text || '✅ Prédictions générées par le modèle ML Snowflake natif';
    
    RETURN result_text;
END;
$$;

-- ========================================================================
-- ÉTAPE 5 : VÉRIFICATIONS
-- ========================================================================

-- Vérifier que le modèle est créé
SHOW MODELS;

-- Tester la nouvelle procédure
CALL RUN_TERRANEX_REAL_ML_PREDICTION();

SELECT 'Modèle ML Snowflake natif créé avec succès !' AS message;






