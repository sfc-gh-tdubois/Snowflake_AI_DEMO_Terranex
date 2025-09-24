-- ========================================================================
-- Vue Sémantique Terranex - terranex_biomethan_semantic_view
-- Version finale avec le nouveau nom et syntaxe simplifiée
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

CREATE OR REPLACE SEMANTIC VIEW SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_SEMANTIC_VIEW
    tables (
        INJECTION_FACT primary key (ID_INJECTION),
        QUALITE_DIM primary key (ID_ANALYSE_QUALITE),
        RESEAU_DIM primary key (ID_POSTE_RESEAU),
        SITE_DIM primary key (ID_SITE),
        TEMPS_DIM primary key (ID_TEMPS)
    )
    relationships (
        INJECTIONS_TO_SITES as INJECTION_FACT(ID_SITE) references SITE_DIM(ID_SITE),
        INJECTION_TO_TEMPS as INJECTION_FACT(ID_TEMPS) references TEMPS_DIM(ID_TEMPS),
        INJECTION_TO_RESEAU as INJECTION_FACT(ID_POSTE_RESEAU) references RESEAU_DIM(ID_POSTE_RESEAU),
        INJECTION_TO_ANALYSE as INJECTION_FACT(ID_ANALYSE_QUALITE) references QUALITE_DIM(ID_ANALYSE_QUALITE)
    )
    facts (
        INJECTION_FACT.ENERGIE_INJECTEE_MWH as energie_mwh,
        INJECTION_FACT.VOLUME_INJECTE_M3 as volume_m3,
        INJECTION_FACT.DEBIT_MOYEN_M3_H as debit_m3_h,
        INJECTION_FACT.PRESSION_INJECTION_BAR as pression_bar,
        INJECTION_FACT.TEMPERATURE_GAZ_CELSIUS as temperature_celsius,
        INJECTION_FACT.DUREE_INJECTION_MINUTES as duree_minutes,
        SITE_DIM.CAPACITE_NOMINALE_MWH_JOUR as capacite_nominale,
        QUALITE_DIM.PCS_KWH_M3 as pcs_kwh_m3,
        QUALITE_DIM.WOBBE_INDEX as wobbe_index,
        QUALITE_DIM.TENEUR_H2S_PPM as teneur_h2s_ppm,
        QUALITE_DIM.TENEUR_CO2_POURCENTAGE as teneur_co2_pct,
        RESEAU_DIM.NIVEAU_PRESSION_BAR as niveau_pression_bar,
        RESEAU_DIM.CAPACITE_INJECTION_MAX_NM3_H as capacite_reseau_max
    )
    dimensions (
        TEMPS_DIM.DATE_COMPLETE as date_complete,
        TEMPS_DIM.ANNEE as annee,
        TEMPS_DIM.TRIMESTRE as trimestre,
        TEMPS_DIM.MOIS_NOM as mois_nom,
        TEMPS_DIM.SEMAINE_NUMERO as semaine_numero,
        TEMPS_DIM.JOUR_DE_LA_SEMAINE as jour_semaine,
        TEMPS_DIM.EST_FERIE as est_ferie,
        TEMPS_DIM.NOM_FERIE as nom_ferie,
        SITE_DIM.NOM_SITE as nom_site,
        SITE_DIM.REGION as region,
        SITE_DIM.DEPARTEMENT as departement,
        SITE_DIM.TECHNOLOGIE_PRODUCTION as technologie,
        SITE_DIM.TYPE_INTRANTS as type_intrants,
        SITE_DIM.NOM_PRODUCTEUR as nom_producteur,
        SITE_DIM.STATUT_OPERATIONNEL as statut_site,
        RESEAU_DIM.NOM_POSTE_INJECTION as nom_poste,
        RESEAU_DIM.TYPE_POSTE as type_poste,
        RESEAU_DIM.ZONE_GEOGRAPHIQUE_RESEAU as zone_reseau,
        RESEAU_DIM.STATUT_OPERATIONNEL as statut_poste,
        QUALITE_DIM.STATUT_CONFORMITE as statut_conformite,
        QUALITE_DIM.LABORATOIRE_ANALYSE as laboratoire,
        QUALITE_DIM.METHODE_ANALYSE as methode_analyse,
        INJECTION_FACT.STATUT_INJECTION as statut_injection
    )
    metrics (
        INJECTION_FACT.ENERGIE_TOTALE as SUM(energie_mwh),
        INJECTION_FACT.VOLUME_TOTAL as SUM(volume_m3),
        INJECTION_FACT.NOMBRE_INJECTIONS as COUNT(1),
        INJECTION_FACT.ENERGIE_MOYENNE as AVG(energie_mwh),
        INJECTION_FACT.DEBIT_MOYEN as AVG(debit_m3_h),
        SITE_DIM.CAPACITE_TOTALE as SUM(capacite_nominale),
        QUALITE_DIM.PCS_MOYEN as AVG(pcs_kwh_m3),
        QUALITE_DIM.H2S_MOYEN as AVG(teneur_h2s_ppm),
        QUALITE_DIM.TAUX_CONFORMITE as (COUNT(CASE WHEN statut_conformite = 'Conforme' THEN 1 END) * 100.0 / COUNT(1))
    )
    comment='Vue sémantique Terranex pour analyse de la production de biométhane - Version finale';

-- Vérifier la création
DESCRIBE SEMANTIC VIEW TERRANEX_BIOMETHAN_SEMANTIC_VIEW;






