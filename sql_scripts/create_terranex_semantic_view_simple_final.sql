-- ========================================================================
-- Vue Sémantique Terranex - terranex_biomethan_semantic_view
-- Version ultra-simplifiée sans alias problématiques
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
        INJECTION_FACT.ENERGIE_INJECTEE_MWH,
        INJECTION_FACT.VOLUME_INJECTE_M3,
        INJECTION_FACT.DEBIT_MOYEN_M3_H,
        SITE_DIM.CAPACITE_NOMINALE_MWH_JOUR,
        QUALITE_DIM.PCS_KWH_M3,
        QUALITE_DIM.WOBBE_INDEX,
        QUALITE_DIM.TENEUR_H2S_PPM,
        QUALITE_DIM.TENEUR_CO2_POURCENTAGE
    )
    dimensions (
        TEMPS_DIM.DATE_COMPLETE,
        TEMPS_DIM.ANNEE,
        TEMPS_DIM.TRIMESTRE,
        TEMPS_DIM.MOIS_NOM,
        SITE_DIM.NOM_SITE,
        SITE_DIM.REGION,
        SITE_DIM.TECHNOLOGIE_PRODUCTION,
        RESEAU_DIM.NOM_POSTE_INJECTION,
        QUALITE_DIM.STATUT_CONFORMITE,
        INJECTION_FACT.STATUT_INJECTION
    )
    metrics (
        INJECTION_FACT.ENERGIE_TOTALE as SUM(ENERGIE_INJECTEE_MWH),
        INJECTION_FACT.VOLUME_TOTAL as SUM(VOLUME_INJECTE_M3),
        INJECTION_FACT.NOMBRE_INJECTIONS as COUNT(1)
    )
    comment='Vue sémantique Terranex pour analyse de la production de biométhane';

-- Vérifier la création
SELECT 'Vue sémantique TERRANEX_BIOMETHAN_SEMANTIC_VIEW créée avec succès' AS statut;






