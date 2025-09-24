-- ========================================================================
-- Vue Sémantique Terranex - terranex_biomethan_semantic_view
-- Version avec syntaxe correcte Snowflake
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
        INJECTION_FACT.ENERGIE_INJECTEE_MWH as energie_mwh 
            comment='Énergie injectée en MWh - KPI principal Terranex',
        INJECTION_FACT.VOLUME_INJECTE_M3 as volume_m3 
            comment='Volume injecté en mètres cubes',
        SITE_DIM.CAPACITE_NOMINALE_MWH_JOUR as capacite_nominale 
            comment='Capacité nominale du site en MWh/jour',
        QUALITE_DIM.PCS_KWH_M3 as pcs_kwh_m3 
            comment='Pouvoir Calorifique Supérieur en kWh/m³',
        QUALITE_DIM.TENEUR_H2S_PPM as teneur_h2s_ppm 
            comment='Teneur H2S en ppm - paramètre critique'
    )
    dimensions (
        TEMPS_DIM.DATE_COMPLETE as date_complete 
            comment='Date complète de l injection',
        TEMPS_DIM.ANNEE as annee 
            comment='Année',
        TEMPS_DIM.TRIMESTRE as trimestre 
            comment='Trimestre',
        SITE_DIM.NOM_SITE as nom_site 
            comment='Nom du site de production',
        SITE_DIM.REGION as region 
            comment='Région administrative',
        SITE_DIM.TECHNOLOGIE_PRODUCTION as technologie 
            comment='Technologie de production',
        RESEAU_DIM.NOM_POSTE_INJECTION as nom_poste 
            comment='Nom du poste d injection',
        QUALITE_DIM.STATUT_CONFORMITE as statut_conformite 
            comment='Statut de conformité réglementaire',
        INJECTION_FACT.STATUT_INJECTION as statut_injection 
            comment='Statut de l injection'
    )
    metrics (
        INJECTION_FACT.ENERGIE_TOTALE as SUM(energie_mwh) 
            comment='Énergie totale injectée en MWh',
        INJECTION_FACT.VOLUME_TOTAL as SUM(volume_m3) 
            comment='Volume total injecté en m³',
        INJECTION_FACT.NOMBRE_INJECTIONS as COUNT(1) 
            comment='Nombre d injections'
    )
    comment='Vue sémantique Terranex pour analyse de la production de biométhane';

-- Vérifier la création
SELECT 'Vue sémantique TERRANEX_BIOMETHAN_SEMANTIC_VIEW créée avec succès' AS statut;






