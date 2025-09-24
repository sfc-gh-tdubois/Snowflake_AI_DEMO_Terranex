-- ========================================================================
-- Vue Sémantique Terranex Simple - TERRANEX_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED
-- Version qui fonctionne avec syntaxe correcte
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

CREATE OR REPLACE SEMANTIC VIEW SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED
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
        SITE_DIM.CAPACITE_NOMINALE_MWH_JOUR as capacite_nominale
    )
    dimensions (
        TEMPS_DIM.DATE_COMPLETE as date_complete,
        TEMPS_DIM.ANNEE as annee,
        TEMPS_DIM.TRIMESTRE as trimestre,
        TEMPS_DIM.MOIS_NOM as mois_nom,
        SITE_DIM.NOM_SITE as nom_site,
        SITE_DIM.REGION as region,
        SITE_DIM.TECHNOLOGIE_PRODUCTION as technologie,
        RESEAU_DIM.NOM_POSTE_INJECTION as poste_nom,
        QUALITE_DIM.STATUT_CONFORMITE as conformite,
        INJECTION_FACT.STATUT_INJECTION as statut_injection
    )
    metrics (
        INJECTION_FACT.ENERGIE_TOTALE as SUM(energie_mwh),
        INJECTION_FACT.VOLUME_TOTAL as SUM(volume_m3),
        INJECTION_FACT.NOMBRE_INJECTIONS as COUNT(1)
    )
    comment='Vue sémantique pour l analyse de la production de biométhane Terranex - Version CODE_GENERATED';






