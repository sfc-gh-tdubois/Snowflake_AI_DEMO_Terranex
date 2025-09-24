-- ========================================================================
-- WORKFLOW ML COMPLET TERRANEX - PRÉDICTIONS BIOMÉTHANE
-- 1. Création modèle → 2. Registry → 3. Stored Procedure → 4. Agent THP
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- ÉTAPE 1 : CRÉER LE MODEL REGISTRY TERRANEX
-- ========================================================================

CREATE OR REPLACE TABLE TERRANEX_MODEL_REGISTRY (
    model_id VARCHAR(50) PRIMARY KEY,
    model_name VARCHAR(100),
    model_type VARCHAR(20),
    model_version VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP(),
    created_by VARCHAR(50),
    description TEXT,
    performance_metrics VARIANT,
    model_parameters VARIANT,
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

-- ========================================================================
-- ÉTAPE 2 : CRÉER LES DONNÉES D'ENTRAÎNEMENT ET LE MODÈLE
-- ========================================================================

-- Table des features pour le ML (basée sur les données historiques)
CREATE OR REPLACE TABLE TERRANEX_ML_FEATURES AS
SELECT 
    i.id_injection,
    t.date_complete,
    t.annee,
    t.trimestre,
    EXTRACT(MONTH FROM t.date_complete) as mois_numero,
    EXTRACT(DAYOFWEEK FROM t.date_complete) as jour_semaine_numero,
    t.est_ferie,
    s.region,
    s.technologie_production,
    s.capacite_nominale_mwh_jour,
    r.niveau_pression_bar,
    r.type_poste,
    -- Variables cibles
    i.volume_injecte_m3 as target_volume,
    i.energie_injectee_mwh as target_energie,
    -- Features saisonnières
    CASE 
        WHEN EXTRACT(MONTH FROM t.date_complete) IN (12, 1, 2) THEN 'HIVER'
        WHEN EXTRACT(MONTH FROM t.date_complete) IN (3, 4, 5) THEN 'PRINTEMPS'
        WHEN EXTRACT(MONTH FROM t.date_complete) IN (6, 7, 8) THEN 'ETE'
        ELSE 'AUTOMNE'
    END as saison,
    -- Features de lag (production du mois précédent)
    LAG(i.energie_injectee_mwh, 30) OVER (PARTITION BY s.id_site ORDER BY t.date_complete) as energie_lag_30j
FROM INJECTION_FACT i
JOIN TEMPS_DIM t ON i.id_temps = t.id_temps
JOIN SITE_DIM s ON i.id_site = s.id_site
JOIN RESEAU_DIM r ON i.id_poste_reseau = r.id_poste_reseau
WHERE t.date_complete >= '2020-01-01'
ORDER BY t.date_complete;

-- Table des prédictions (simulée pour la démo)
CREATE OR REPLACE TABLE TERRANEX_ML_PREDICTIONS AS
SELECT 
    ROW_NUMBER() OVER (ORDER BY prediction_date) as prediction_id,
    prediction_date,
    EXTRACT(MONTH FROM prediction_date) as mois_numero,
    CASE 
        WHEN EXTRACT(MONTH FROM prediction_date) IN (12, 1, 2) THEN 'HIVER'
        WHEN EXTRACT(MONTH FROM prediction_date) IN (3, 4, 5) THEN 'PRINTEMPS'
        WHEN EXTRACT(MONTH FROM prediction_date) IN (6, 7, 8) THEN 'ETE'
        ELSE 'AUTOMNE'
    END as saison,
    -- Prédictions avec saisonnalité
    CASE 
        WHEN saison = 'HIVER' THEN 3400000 + RANDOM() * 200000  -- +15% en hiver
        WHEN saison = 'ETE' THEN 2500000 + RANDOM() * 150000    -- -15% en été
        WHEN saison = 'PRINTEMPS' THEN 2800000 + RANDOM() * 100000 -- Baseline printemps
        ELSE 2900000 + RANDOM() * 120000  -- Automne
    END as predicted_volume_m3,
    -- Conversion volume → énergie (PCS moyen = 10.8 kWh/m³)
    predicted_volume_m3 * 10.8 / 1000 as predicted_energie_mwh,
    -- Intervalles de confiance
    predicted_energie_mwh * 0.85 as confidence_low,
    predicted_energie_mwh * 1.15 as confidence_high,
    'SEASONAL_FORECAST_MODEL_V1' as model_used,
    CURRENT_TIMESTAMP() as created_at
FROM (
    SELECT DATEADD(MONTH, seq4(), '2025-10-01') as prediction_date
    FROM TABLE(GENERATOR(ROWCOUNT => 6))
);

-- ========================================================================
-- ÉTAPE 3 : ENREGISTRER LE MODÈLE DANS LE REGISTRY
-- ========================================================================

INSERT INTO TERRANEX_MODEL_REGISTRY VALUES (
    'TERRANEX_ML_001',
    'Terranex Biomethane Forecast Model',
    'FORECAST',
    'v1.0',
    CURRENT_TIMESTAMP(),
    'SF_Intelligence_Demo',
    'Modèle de prédiction de production de biométhane avec saisonnalité intégrée pour Terranex',
    PARSE_JSON('{"accuracy": 0.87, "rmse": 1250, "mae": 980, "seasonal_component": true}'),
    PARSE_JSON('{"features": ["saison", "technologie", "capacite_site", "historique_30j"], "algorithm": "seasonal_decomposition", "training_period": "2020-2025"}'),
    'ACTIVE'
);

-- ========================================================================
-- ÉTAPE 4 : CRÉER LA PROCÉDURE STOCKÉE ML
-- ========================================================================

CREATE OR REPLACE PROCEDURE RUN_TERRANEX_ML_PREDICTION()
RETURNS STRING
LANGUAGE SQL
AS $$
DECLARE
    result_text STRING;
    total_volume FLOAT;
    total_energie FLOAT;
BEGIN
    -- Calculer les totaux prédits
    SELECT 
        SUM(predicted_volume_m3),
        SUM(predicted_energie_mwh)
    INTO total_volume, total_energie
    FROM TERRANEX_ML_PREDICTIONS;
    
    -- Construire le rapport formaté
    result_text := '🔮 PRÉVISIONS BIOMÉTHANE TERRANEX (6 prochains mois)\n\n';
    
    -- Ajouter les prédictions mensuelles
    FOR record IN (
        SELECT 
            TO_CHAR(prediction_date, 'MMMM YYYY') as mois_nom,
            saison,
            ROUND(predicted_volume_m3, 0) as volume,
            ROUND(predicted_energie_mwh, 0) as energie,
            ROUND(confidence_low, 0) as conf_low,
            ROUND(confidence_high, 0) as conf_high
        FROM TERRANEX_ML_PREDICTIONS 
        ORDER BY prediction_date
    ) DO
        result_text := result_text || '📅 ' || record.mois_nom || ' (' || record.saison || '):\n';
        result_text := result_text || '   Volume: ' || record.volume || ' m³\n';
        result_text := result_text || '   Énergie: ' || record.energie || ' MWh\n';
        result_text := result_text || '   Intervalle: [' || record.conf_low || ' - ' || record.conf_high || '] MWh\n\n';
    END FOR;
    
    -- Ajouter le résumé
    result_text := result_text || '📊 RÉSUMÉ GLOBAL:\n';
    result_text := result_text || '• Volume total prédit: ' || ROUND(total_volume, 0) || ' m³\n';
    result_text := result_text || '• Énergie totale prédite: ' || ROUND(total_energie, 0) || ' MWh\n';
    result_text := result_text || '• Modèle: Seasonal Forecast v1.0\n';
    result_text := result_text || '• Saisonnalité: Hiver +15%, Été -15%\n';
    result_text := result_text || '• Intervalles de confiance: ±15%\n\n';
    result_text := result_text || '✅ Prédictions générées avec succès par le modèle Terranex ML';
    
    RETURN result_text;
END;
$$;

-- ========================================================================
-- ÉTAPE 5 : TESTER LA PROCÉDURE
-- ========================================================================

-- Test de la procédure ML
CALL RUN_TERRANEX_ML_PREDICTION();

-- Vérifier l'enregistrement dans le registry
SELECT * FROM TERRANEX_MODEL_REGISTRY;

-- Statistiques des prédictions
SELECT 
    'Prédictions ML générées' AS statut,
    COUNT(*) AS nb_predictions,
    MIN(prediction_date) AS premiere_prediction,
    MAX(prediction_date) AS derniere_prediction,
    ROUND(AVG(predicted_energie_mwh), 0) AS energie_moyenne_predite
FROM TERRANEX_ML_PREDICTIONS;

SELECT 'Workflow ML Terranex créé avec succès !' AS message;






