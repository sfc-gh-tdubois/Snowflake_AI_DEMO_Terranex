-- ========================================================================
-- Vue Sémantique Terranex - NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED
-- Basée sur la classification exacte des colonnes fournie par l'utilisateur
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

CREATE OR REPLACE SEMANTIC VIEW SF_AI_DEMO.DEMO_SCHEMA.NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED
    tables (
        INJECTION_FACT primary key (ID_INJECTION) 
            comment='Table de faits centrale avec les injections de biométhane',
        SITE_DIM primary key (ID_SITE) 
            comment='Sites de production de biométhane',
        TEMPS_DIM primary key (ID_TEMPS) 
            comment='Dimension temporelle avec calendrier français',
        RESEAU_DIM primary key (ID_POSTE_RESEAU) 
            comment='Postes d injection sur le réseau Terranex',
        QUALITE_DIM primary key (ID_ANALYSE_QUALITE) 
            comment='Analyses de qualité du biométhane'
    )
    relationships (
        INJECTIONS_TO_SITES as INJECTION_FACT(ID_SITE) references SITE_DIM(ID_SITE),
        INJECTIONS_TO_TEMPS as INJECTION_FACT(ID_TEMPS) references TEMPS_DIM(ID_TEMPS),
        INJECTIONS_TO_RESEAU as INJECTION_FACT(ID_POSTE_RESEAU) references RESEAU_DIM(ID_POSTE_RESEAU),
        INJECTIONS_TO_QUALITE as INJECTION_FACT(ID_ANALYSE_QUALITE) references QUALITE_DIM(ID_ANALYSE_QUALITE)
    )
    facts (
        -- FACTS de INJECTION_FACT (6 facts)
        INJECTION_FACT.VOLUME_INJECTE_M3 as volume_injecte_m3
            comment='Volume de biométhane injecté en mètres cubes',
        INJECTION_FACT.ENERGIE_INJECTEE_MWH as energie_injectee_mwh
            comment='Énergie de biométhane injectée en MWh - KPI principal Terranex',
        INJECTION_FACT.DEBIT_MOYEN_M3_H as debit_moyen_m3_h
            comment='Débit moyen d injection en m³/h',
        INJECTION_FACT.PRESSION_INJECTION_BAR as pression_injection_bar
            comment='Pression d injection en bars',
        INJECTION_FACT.TEMPERATURE_GAZ_CELSIUS as temperature_gaz_celsius
            comment='Température du gaz injecté en °C',
        INJECTION_FACT.DUREE_INJECTION_MINUTES as duree_injection_minutes
            comment='Durée de l injection en minutes',
        
        -- FACTS de SITE_DIM (1 fact)
        SITE_DIM.CAPACITE_NOMINALE_MWH_JOUR as capacite_nominale_mwh_jour
            comment='Capacité nominale du site en MWh/jour',
        
        -- FACTS de RESEAU_DIM (2 facts)
        RESEAU_DIM.NIVEAU_PRESSION_BAR as niveau_pression_bar
            comment='Niveau de pression du réseau en bars',
        RESEAU_DIM.CAPACITE_INJECTION_MAX_NM3_H as capacite_injection_max_nm3_h
            comment='Capacité maximale d injection du poste en Nm³/h',
        
        -- FACTS de QUALITE_DIM (6 facts)
        QUALITE_DIM.PCS_KWH_M3 as pcs_kwh_m3
            comment='Pouvoir Calorifique Supérieur en kWh/m³',
        QUALITE_DIM.WOBBE_INDEX as wobbe_index
            comment='Indice de Wobbe pour l interchangeabilité',
        QUALITE_DIM.TENEUR_H2S_PPM as teneur_h2s_ppm
            comment='Teneur H2S en ppm - paramètre critique',
        QUALITE_DIM.TENEUR_CO2_POURCENTAGE as teneur_co2_pourcentage
            comment='Teneur CO2 en pourcentage',
        QUALITE_DIM.TEMPERATURE_ANALYSE_CELSIUS as temperature_analyse_celsius
            comment='Température lors de l analyse en °C',
        QUALITE_DIM.PRESSION_ANALYSE_BAR as pression_analyse_bar
            comment='Pression lors de l analyse en bars'
    )
    dimensions (
        -- TIME DIMENSIONS de TEMPS_DIM (8 time dimensions)
        TEMPS_DIM.ID_TEMPS as id_temps
            comment='Identifiant temporel',
        TEMPS_DIM.DATE_COMPLETE as date_complete
            comment='Date complète de l injection',
        TEMPS_DIM.ANNEE as annee
            comment='Année de l injection',
        TEMPS_DIM.TRIMESTRE as trimestre
            comment='Trimestre (T1, T2, T3, T4)',
        TEMPS_DIM.MOIS_NOM as mois_nom
            comment='Nom du mois en français',
        TEMPS_DIM.SEMAINE_NUMERO as semaine_numero
            comment='Numéro de semaine dans l année',
        TEMPS_DIM.JOUR_DE_LA_SEMAINE as jour_de_la_semaine
            comment='Jour de la semaine en français',
        TEMPS_DIM.EST_FERIE as est_ferie
            comment='Indicateur jour férié français',
        
        -- DIMENSIONS de TEMPS_DIM (1 dimension)
        TEMPS_DIM.NOM_FERIE as nom_ferie
            comment='Nom du jour férié français',
        
        -- TIME DIMENSIONS de SITE_DIM (1 time dimension)
        SITE_DIM.DATE_MISE_EN_SERVICE as date_mise_en_service_site
            comment='Date de mise en service du site',
        
        -- DIMENSIONS de SITE_DIM (11 dimensions)
        SITE_DIM.ID_SITE as id_site
            comment='Identifiant unique du site',
        SITE_DIM.NOM_SITE as nom_site
            comment='Nom du site de production',
        SITE_DIM.ID_PRODUCTEUR as id_producteur
            comment='Identifiant du producteur',
        SITE_DIM.NOM_PRODUCTEUR as nom_producteur
            comment='Nom de l entreprise productrice',
        SITE_DIM.TECHNOLOGIE_PRODUCTION as technologie_production
            comment='Technologie de production utilisée',
        SITE_DIM.TYPE_INTRANTS as type_intrants
            comment='Types d intrants utilisés',
        SITE_DIM.REGION as region
            comment='Région administrative française',
        SITE_DIM.DEPARTEMENT as departement
            comment='Département français',
        SITE_DIM.CODE_POSTAL as code_postal
            comment='Code postal du site',
        SITE_DIM.STATUT_OPERATIONNEL as statut_operationnel_site
            comment='Statut opérationnel du site',
        SITE_DIM.COORDONNEES_GPS as coordonnees_gps_site
            comment='Coordonnées GPS du site',
        
        -- TIME DIMENSIONS de RESEAU_DIM (1 time dimension)
        RESEAU_DIM.DATE_MISE_EN_SERVICE as date_mise_en_service_reseau
            comment='Date de mise en service du poste réseau',
        
        -- DIMENSIONS de RESEAU_DIM (9 dimensions)
        RESEAU_DIM.ID_POSTE_RESEAU as id_poste_reseau
            comment='Identifiant unique du poste réseau',
        RESEAU_DIM.NOM_POSTE_INJECTION as nom_poste_injection
            comment='Nom du poste d injection',
        RESEAU_DIM.RESPONSABLE_EXPLOITATION_RESEAU as responsable_exploitation_reseau
            comment='Responsable de l exploitation',
        RESEAU_DIM.ZONE_GEOGRAPHIQUE_RESEAU as zone_geographique_reseau
            comment='Zone géographique du réseau',
        RESEAU_DIM.TYPE_POSTE as type_poste
            comment='Type technique du poste',
        RESEAU_DIM.STATUT_OPERATIONNEL as statut_operationnel_reseau
            comment='Statut opérationnel du poste',
        RESEAU_DIM.COORDONNEES_GPS as coordonnees_gps_reseau
            comment='Coordonnées GPS du poste',
        
        -- TIME DIMENSIONS de QUALITE_DIM (1 time dimension)
        QUALITE_DIM.TIMESTAMP_ANALYSE as timestamp_analyse
            comment='Date et heure de l analyse',
        
        -- DIMENSIONS de QUALITE_DIM (6 dimensions)
        QUALITE_DIM.ID_ANALYSE_QUALITE as id_analyse_qualite
            comment='Identifiant unique de l analyse',
        QUALITE_DIM.STATUT_CONFORMITE as statut_conformite
            comment='Statut de conformité réglementaire',
        QUALITE_DIM.LABORATOIRE_ANALYSE as laboratoire_analyse
            comment='Laboratoire ayant effectué l analyse',
        QUALITE_DIM.METHODE_ANALYSE as methode_analyse
            comment='Méthode d analyse utilisée',
        QUALITE_DIM.OPERATEUR_ANALYSE as operateur_analyse
            comment='Opérateur ayant réalisé l analyse',
        QUALITE_DIM.COMMENTAIRES as commentaires
            comment='Commentaires sur l analyse',
        
        -- DIMENSIONS de INJECTION_FACT (6 dimensions)
        INJECTION_FACT.ID_INJECTION as id_injection
            comment='Identifiant unique de l injection',
        INJECTION_FACT.ID_SITE as id_site_fact
            comment='Référence au site depuis la table de faits',
        INJECTION_FACT.ID_TEMPS as id_temps_fact
            comment='Référence temporelle depuis la table de faits',
        INJECTION_FACT.ID_POSTE_RESEAU as id_poste_reseau_fact
            comment='Référence au poste réseau depuis la table de faits',
        INJECTION_FACT.ID_ANALYSE_QUALITE as id_analyse_qualite_fact
            comment='Référence à l analyse qualité depuis la table de faits',
        INJECTION_FACT.STATUT_INJECTION as statut_injection
            comment='Statut de l injection (NORMAL, REDUIT, ARRETE)'
    )
    metrics (
        -- Métriques énergétiques principales
        INJECTION_FACT.ENERGIE_TOTALE as SUM(energie_injectee_mwh)
            comment='Énergie totale injectée en MWh - KPI principal Terranex',
        INJECTION_FACT.ENERGIE_MOYENNE as AVG(energie_injectee_mwh)
            comment='Énergie moyenne par injection en MWh',
        
        -- Métriques volumétriques
        INJECTION_FACT.VOLUME_TOTAL as SUM(volume_injecte_m3)
            comment='Volume total injecté en m³',
        INJECTION_FACT.VOLUME_MOYEN as AVG(volume_injecte_m3)
            comment='Volume moyen par injection en m³',
        
        -- Métriques opérationnelles
        INJECTION_FACT.NOMBRE_INJECTIONS as COUNT(*)
            comment='Nombre total d injections',
        INJECTION_FACT.DEBIT_MOYEN_GLOBAL as AVG(debit_moyen_m3_h)
            comment='Débit moyen global en m³/h',
        
        -- Métriques de capacité
        SITE_DIM.CAPACITE_TOTALE as SUM(capacite_nominale_mwh_jour)
            comment='Capacité totale des sites en MWh/jour',
        SITE_DIM.NOMBRE_SITES as COUNT(DISTINCT nom_site)
            comment='Nombre de sites distincts',
        
        -- Métriques réseau
        RESEAU_DIM.CAPACITE_RESEAU_TOTALE as SUM(capacite_injection_max_nm3_h)
            comment='Capacité totale réseau en Nm³/h',
        RESEAU_DIM.NOMBRE_POSTES as COUNT(DISTINCT nom_poste_injection)
            comment='Nombre de postes distincts',
        
        -- Métriques qualité
        QUALITE_DIM.PCS_MOYEN as AVG(pcs_kwh_m3)
            comment='PCS moyen en kWh/m³',
        QUALITE_DIM.H2S_MOYEN as AVG(teneur_h2s_ppm)
            comment='H2S moyen en ppm',
        QUALITE_DIM.CO2_MOYEN as AVG(teneur_co2_pourcentage)
            comment='CO2 moyen en pourcentage',
        QUALITE_DIM.NOMBRE_ANALYSES as COUNT(DISTINCT id_analyse_qualite)
            comment='Nombre d analyses distinctes'
    )
    comment='Vue sémantique complète Terranex pour analyse production biométhane - Version CODE_GENERATED basée sur classification exacte des colonnes';

-- Vérification
SHOW SEMANTIC VIEWS LIKE '%CODE_GENERATED%';

SELECT 'Vue sémantique NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED créée avec succès !' AS status;
