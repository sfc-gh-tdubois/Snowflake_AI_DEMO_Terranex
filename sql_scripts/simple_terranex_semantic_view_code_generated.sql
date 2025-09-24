-- ========================================================================
-- Vue Sémantique Terranex SIMPLIFIÉE avec suffixe _CODE_GENERATED
-- Basée exactement sur la structure de la vue existante
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

CREATE OR REPLACE SEMANTIC VIEW SF_AI_DEMO.DEMO_SCHEMA.NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED
    tables (
        INJECTION_FACT primary key (ID_INJECTION),
        SITE_DIM primary key (ID_SITE),
        TEMPS_DIM primary key (ID_TEMPS),
        RESEAU_DIM primary key (ID_POSTE_RESEAU),
        QUALITE_DIM primary key (ID_ANALYSE_QUALITE)
    )
    relationships (
        INJECTIONS_TO_SITES as INJECTION_FACT(ID_SITE) references SITE_DIM(ID_SITE),
        INJECTION_TO_TEMPS as INJECTION_FACT(ID_TEMPS) references TEMPS_DIM(ID_TEMPS),
        INJECTION_TO_RESEAU as INJECTION_FACT(ID_POSTE_RESEAU) references RESEAU_DIM(ID_POSTE_RESEAU),
        INJECTION_TO_ANALYSE as INJECTION_FACT(ID_ANALYSE_QUALITE) references QUALITE_DIM(ID_ANALYSE_QUALITE)
    )
    facts (
        -- Facts exactement comme dans la vue existante
        INJECTION_FACT.ENERGIE_INJECTEE_MWH,
        INJECTION_FACT.VOLUME_INJECTE_M3,
        INJECTION_FACT.DEBIT_MOYEN_M3_H,
        INJECTION_FACT.PRESSION_INJECTION_BAR,
        INJECTION_FACT.TEMPERATURE_GAZ_CELSIUS,
        INJECTION_FACT.DUREE_INJECTION_MINUTES,
        
        SITE_DIM.CAPACITE_NOMINALE_MWH_JOUR,
        
        RESEAU_DIM.NIVEAU_PRESSION_BAR,
        RESEAU_DIM.CAPACITE_INJECTION_MAX_NM3_H,
        
        QUALITE_DIM.PCS_KWH_M3,
        QUALITE_DIM.WOBBE_INDEX,
        QUALITE_DIM.TENEUR_H2S_PPM,
        QUALITE_DIM.TENEUR_CO2_POURCENTAGE,
        QUALITE_DIM.TEMPERATURE_ANALYSE_CELSIUS,
        QUALITE_DIM.PRESSION_ANALYSE_BAR,
        
        TEMPS_DIM.ANNEE,
        TEMPS_DIM.SEMAINE_NUMERO
    )
    dimensions (
        -- Dimensions temporelles
        TEMPS_DIM.DATE_COMPLETE,
        TEMPS_DIM.TRIMESTRE,
        TEMPS_DIM.MOIS_NOM,
        TEMPS_DIM.JOUR_DE_LA_SEMAINE,
        TEMPS_DIM.EST_FERIE,
        TEMPS_DIM.NOM_FERIE,
        TEMPS_DIM.ID_TEMPS,
        
        -- Dimensions de sites
        SITE_DIM.NOM_SITE,
        SITE_DIM.NOM_PRODUCTEUR,
        SITE_DIM.TECHNOLOGIE_PRODUCTION,
        SITE_DIM.TYPE_INTRANTS,
        SITE_DIM.REGION,
        SITE_DIM.DEPARTEMENT,
        SITE_DIM.CODE_POSTAL,
        SITE_DIM.STATUT_OPERATIONNEL,
        SITE_DIM.COORDONNEES_GPS,
        SITE_DIM.ID_PRODUCTEUR,
        SITE_DIM.ID_SITE,
        
        -- Dimensions réseau
        RESEAU_DIM.NOM_POSTE_INJECTION,
        RESEAU_DIM.ZONE_GEOGRAPHIQUE_RESEAU,
        RESEAU_DIM.TYPE_POSTE,
        RESEAU_DIM.RESPONSABLE_EXPLOITATION_RESEAU,
        RESEAU_DIM.STATUT_OPERATIONNEL,
        RESEAU_DIM.COORDONNEES_GPS,
        RESEAU_DIM.ID_POSTE_RESEAU,
        
        -- Dimensions qualité
        QUALITE_DIM.STATUT_CONFORMITE,
        QUALITE_DIM.LABORATOIRE_ANALYSE,
        QUALITE_DIM.METHODE_ANALYSE,
        QUALITE_DIM.OPERATEUR_ANALYSE,
        QUALITE_DIM.COMMENTAIRES,
        QUALITE_DIM.ID_ANALYSE_QUALITE,
        
        -- Dimensions de la table de faits
        INJECTION_FACT.STATUT_INJECTION,
        INJECTION_FACT.ID_INJECTION,
        INJECTION_FACT.ID_SITE,
        INJECTION_FACT.ID_TEMPS,
        INJECTION_FACT.ID_POSTE_RESEAU,
        INJECTION_FACT.ID_ANALYSE_QUALITE
    )
    metrics (
        -- Métrique principale existante
        INJECTION_FACT.ENERGIE_TOTALE as SUM(ENERGIE_INJECTEE_MWH)
    )
    comment='Vue sémantique pour l analyse de la production de biométhane Terranex - Version générée automatiquement avec suffixe _CODE_GENERATED';

-- Vérification
SHOW SEMANTIC VIEWS LIKE '%CODE_GENERATED%';

SELECT 'Vue sémantique NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED créée avec succès !' AS status;
