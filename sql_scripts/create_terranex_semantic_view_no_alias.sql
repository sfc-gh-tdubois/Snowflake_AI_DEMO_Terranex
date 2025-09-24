-- ========================================================================
-- Vue Sémantique Terranex - terranex_biomethan_semantic_view
-- Version sans alias dans les metrics
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

create or replace semantic view SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_SEMANTIC_VIEW
    tables (
        INJECTIONS as INJECTION_FACT primary key (ID_INJECTION) with synonyms=('injections biométhane','production','données injection') comment='Table de faits des injections de biométhane Terranex',
        SITES as SITE_DIM primary key (ID_SITE) with synonyms=('sites','installations','unités production') comment='Sites de production de biométhane',
        CALENDRIER as TEMPS_DIM primary key (ID_TEMPS) with synonyms=('temps','dates','calendrier') comment='Dimension temporelle avec jours fériés français',
        RESEAU as RESEAU_DIM primary key (ID_POSTE_RESEAU) with synonyms=('réseau','postes injection','infrastructure') comment='Postes d injection réseau Terranex',
        QUALITE as QUALITE_DIM primary key (ID_ANALYSE_QUALITE) with synonyms=('qualité','analyses','contrôle qualité') comment='Analyses de qualité du biométhane'
    )
    relationships (
        INJECTIONS_TO_SITES as INJECTIONS(ID_SITE) references SITES(ID_SITE),
        INJECTIONS_TO_CALENDRIER as INJECTIONS(ID_TEMPS) references CALENDRIER(ID_TEMPS),
        INJECTIONS_TO_RESEAU as INJECTIONS(ID_POSTE_RESEAU) references RESEAU(ID_POSTE_RESEAU),
        INJECTIONS_TO_QUALITE as INJECTIONS(ID_ANALYSE_QUALITE) references QUALITE(ID_ANALYSE_QUALITE)
    )
    facts (
        INJECTIONS.ENERGIE_INJECTEE_MWH as energie_mwh comment='Énergie injectée en MWh - KPI principal Terranex',
        INJECTIONS.VOLUME_INJECTE_M3 as volume_m3 comment='Volume injecté en mètres cubes',
        SITES.CAPACITE_NOMINALE_MWH_JOUR as capacite_nominale comment='Capacité nominale du site en MWh/jour',
        QUALITE.PCS_KWH_M3 as pcs_kwh_m3 comment='Pouvoir Calorifique Supérieur en kWh/m³',
        QUALITE.TENEUR_H2S_PPM as teneur_h2s_ppm comment='Teneur H2S en ppm - paramètre critique'
    )
    dimensions (
        CALENDRIER.DATE_COMPLETE as date_complete comment='Date complète',
        CALENDRIER.ANNEE as annee comment='Année',
        CALENDRIER.TRIMESTRE as trimestre comment='Trimestre',
        CALENDRIER.MOIS_NOM as mois_nom comment='Nom du mois',
        SITES.NOM_SITE as nom_site comment='Nom du site',
        SITES.REGION as region comment='Région',
        SITES.TECHNOLOGIE_PRODUCTION as technologie comment='Technologie de production',
        RESEAU.NOM_POSTE_INJECTION as nom_poste comment='Nom du poste',
        QUALITE.STATUT_CONFORMITE as statut_conformite comment='Statut de conformité',
        INJECTIONS.STATUT_INJECTION as statut_injection comment='Statut de l injection'
    )
    metrics (
        INJECTIONS.ENERGIE_TOTALE as SUM(INJECTIONS.ENERGIE_INJECTEE_MWH) comment='Énergie totale en MWh',
        INJECTIONS.VOLUME_TOTAL as SUM(INJECTIONS.VOLUME_INJECTE_M3) comment='Volume total en m³',
        INJECTIONS.NOMBRE_INJECTIONS as COUNT(1) comment='Nombre d injections'
    )
    comment='Vue sémantique Terranex pour analyse de la production de biométhane';

-- Vérifier la création
SELECT 'Vue sémantique TERRANEX_BIOMETHAN_SEMANTIC_VIEW créée avec succès' AS statut;






