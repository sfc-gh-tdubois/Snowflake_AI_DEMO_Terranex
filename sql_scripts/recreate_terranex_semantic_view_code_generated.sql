-- ========================================================================
-- Recréation de la Vue Sémantique Terranex avec suffixe _CODE_GENERATED
-- Basée sur l'analyse de la vue existante NATRAN_BIOMETHAN_SEMANTIC_VIEW
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

CREATE OR REPLACE SEMANTIC VIEW SF_AI_DEMO.DEMO_SCHEMA.NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED
    tables (
        -- Table de faits centrale
        INJECTION_FACT primary key (ID_INJECTION)
            with synonyms=('injections biométhane','production gaz','injections réseau','données production')
            comment='Données factuelles d injection de biométhane sur le réseau Terranex',
        
        -- Tables de dimensions
        SITE_DIM primary key (ID_SITE)
            with synonyms=('sites production','unités méthanisation','installations biométhane','sites producteurs')
            comment='Sites de production de biométhane avec caractéristiques techniques',
            
        TEMPS_DIM primary key (ID_TEMPS)
            with synonyms=('temps','dates','calendrier','période','temporalité')
            comment='Dimension temporelle avec jours fériés français et métadonnées calendaires',
            
        RESEAU_DIM primary key (ID_POSTE_RESEAU)
            with synonyms=('réseau transport','postes injection','infrastructure réseau','points injection')
            comment='Postes d injection sur le réseau de transport de gaz Terranex',
            
        QUALITE_DIM primary key (ID_ANALYSE_QUALITE)
            with synonyms=('analyses qualité','contrôle qualité','chromatographie','conformité gaz')
            comment='Analyses de qualité du biométhane avec paramètres réglementaires'
    )
    relationships (
        -- Relations entre tables (basées sur la vue existante)
        INJECTIONS_TO_SITES as INJECTION_FACT(ID_SITE) references SITE_DIM(ID_SITE),
        INJECTION_TO_TEMPS as INJECTION_FACT(ID_TEMPS) references TEMPS_DIM(ID_TEMPS),
        INJECTION_TO_RESEAU as INJECTION_FACT(ID_POSTE_RESEAU) references RESEAU_DIM(ID_POSTE_RESEAU),
        INJECTION_TO_ANALYSE as INJECTION_FACT(ID_ANALYSE_QUALITE) references QUALITE_DIM(ID_ANALYSE_QUALITE)
    )
    facts (
        -- FACTS de INJECTION_FACT (6 facts identifiés)
        INJECTION_FACT.ENERGIE_INJECTEE_MWH as energie_injectee_mwh
            comment='Énergie de biométhane injectée en mégawattheure - KPI principal Terranex',
        INJECTION_FACT.VOLUME_INJECTE_M3 as volume_injecte_m3
            comment='Volume de biométhane injecté en mètres cubes',
        INJECTION_FACT.DEBIT_MOYEN_M3_H as debit_moyen_m3_h
            comment='Débit moyen d injection en mètres cubes par heure',
        INJECTION_FACT.PRESSION_INJECTION_BAR as pression_injection_bar
            comment='Pression d injection en bars',
        INJECTION_FACT.TEMPERATURE_GAZ_CELSIUS as temperature_gaz_celsius
            comment='Température du gaz injecté en degrés Celsius',
        INJECTION_FACT.DUREE_INJECTION_MINUTES as duree_injection_minutes
            comment='Durée de l injection en minutes',
        
        -- FACTS de SITE_DIM (1 fact identifié)
        SITE_DIM.CAPACITE_NOMINALE_MWH_JOUR as capacite_nominale_mwh_jour
            comment='Capacité de production nominale du site en MWh par jour',
        
        -- FACTS de RESEAU_DIM (2 facts identifiés)
        RESEAU_DIM.NIVEAU_PRESSION_BAR as niveau_pression_bar
            comment='Niveau de pression du réseau à ce poste en bars',
        RESEAU_DIM.CAPACITE_INJECTION_MAX_NM3_H as capacite_injection_max_nm3_h
            comment='Capacité maximale d injection du poste en Nm³/h',
        
        -- FACTS de QUALITE_DIM (6 facts identifiés)
        QUALITE_DIM.PCS_KWH_M3 as pcs_kwh_m3
            comment='Pouvoir Calorifique Supérieur en kWh/m³',
        QUALITE_DIM.WOBBE_INDEX as wobbe_index
            comment='Indice de Wobbe pour l interchangeabilité des gaz',
        QUALITE_DIM.TENEUR_H2S_PPM as teneur_h2s_ppm
            comment='Teneur en sulfure d hydrogène en ppm - paramètre toxique réglementé',
        QUALITE_DIM.TENEUR_CO2_POURCENTAGE as teneur_co2_pourcentage
            comment='Teneur en dioxyde de carbone en pourcentage',
        QUALITE_DIM.TEMPERATURE_ANALYSE_CELSIUS as temperature_analyse_celsius
            comment='Température lors de l analyse en degrés Celsius',
        QUALITE_DIM.PRESSION_ANALYSE_BAR as pression_analyse_bar
            comment='Pression lors de l analyse en bars',
        
        -- FACTS de TEMPS_DIM (2 facts identifiés - probablement mal classifiés)
        TEMPS_DIM.ANNEE as annee_fact
            comment='Année comme valeur numérique',
        TEMPS_DIM.SEMAINE_NUMERO as semaine_numero_fact
            comment='Numéro de semaine comme valeur numérique'
    )
    dimensions (
        -- TIME DIMENSIONS de TEMPS_DIM
        TEMPS_DIM.DATE_COMPLETE as date_complete
            with synonyms=('date','jour','date injection','date production')
            comment='Date complète de l injection',
        TEMPS_DIM.TRIMESTRE as trimestre
            with synonyms=('trimestre','quarter','T1','T2','T3','T4','saison')
            comment='Trimestre de l injection (T1=hiver, T2=printemps, T3=été, T4=automne)',
        TEMPS_DIM.MOIS_NOM as mois_nom
            with synonyms=('mois','month','mois nom','période mensuelle')
            comment='Nom du mois en français',
        TEMPS_DIM.JOUR_DE_LA_SEMAINE as jour_de_la_semaine
            with synonyms=('jour semaine','weekday','lundi','mardi','mercredi','jeudi','vendredi','samedi','dimanche')
            comment='Jour de la semaine en français',
        TEMPS_DIM.EST_FERIE as est_ferie
            with synonyms=('jour férié','ferie','holiday','jour chômé','férié')
            comment='Indicateur si le jour est un jour férié français',
        TEMPS_DIM.NOM_FERIE as nom_ferie
            with synonyms=('nom férié','fête','holiday name','jour férié nom')
            comment='Nom du jour férié français',
        
        -- DIMENSIONS de SITE_DIM
        SITE_DIM.NOM_SITE as nom_site
            with synonyms=('site','nom site','installation','unité production','site production')
            comment='Nom du site de production de biométhane',
        SITE_DIM.NOM_PRODUCTEUR as nom_producteur
            with synonyms=('producteur','exploitant','entreprise','société','opérateur')
            comment='Nom de l entreprise qui exploite le site',
        SITE_DIM.TECHNOLOGIE_PRODUCTION as technologie_production
            with synonyms=('technologie','procédé','tech','méthode production','type production')
            comment='Technologie de production utilisée (méthanisation, pyrogazéification, etc.)',
        SITE_DIM.TYPE_INTRANTS as type_intrants
            with synonyms=('intrants','matières premières','substrats','déchets','biomasse','matière organique')
            comment='Types d intrants utilisés pour la production',
        SITE_DIM.REGION as region
            with synonyms=('région','zone géographique','territoire','secteur géographique')
            comment='Région administrative française du site',
        SITE_DIM.DEPARTEMENT as departement
            with synonyms=('département','dept','département français')
            comment='Département français du site',
        SITE_DIM.CODE_POSTAL as code_postal
            with synonyms=('code postal','CP','postal','zip')
            comment='Code postal du site',
        SITE_DIM.STATUT_OPERATIONNEL as statut_operationnel_site
            with synonyms=('statut site','état site','statut opérationnel','disponibilité site')
            comment='Statut opérationnel du site (ACTIF, MAINTENANCE, ARRETE)',
        SITE_DIM.COORDONNEES_GPS as coordonnees_gps_site
            with synonyms=('GPS','coordonnées','géolocalisation','latitude longitude')
            comment='Coordonnées GPS du site (latitude,longitude)',
        
        -- DIMENSIONS de RESEAU_DIM
        RESEAU_DIM.NOM_POSTE_INJECTION as nom_poste_injection
            with synonyms=('poste','poste injection','point injection','infrastructure','nom poste')
            comment='Nom du poste d injection sur le réseau Terranex',
        RESEAU_DIM.ZONE_GEOGRAPHIQUE_RESEAU as zone_geographique_reseau
            with synonyms=('zone réseau','zone géographique','secteur réseau','territoire réseau')
            comment='Zone géographique de découpage interne du réseau Terranex',
        RESEAU_DIM.TYPE_POSTE as type_poste
            with synonyms=('type poste','catégorie poste','classification poste')
            comment='Type technique du poste (Injection HP, MP, THT, Test, Expérimentale)',
        RESEAU_DIM.RESPONSABLE_EXPLOITATION_RESEAU as responsable_exploitation_reseau
            with synonyms=('équipe','responsable','exploitation','équipe exploitation','responsable réseau')
            comment='Équipe ou personne responsable de l exploitation de ce poste',
        RESEAU_DIM.STATUT_OPERATIONNEL as statut_operationnel_reseau
            with synonyms=('statut poste','état poste','disponibilité poste','statut réseau')
            comment='Statut opérationnel du poste réseau',
        RESEAU_DIM.COORDONNEES_GPS as coordonnees_gps_reseau
            with synonyms=('GPS poste','coordonnées poste','géolocalisation poste')
            comment='Coordonnées GPS du poste réseau',
        
        -- DIMENSIONS de QUALITE_DIM
        QUALITE_DIM.STATUT_CONFORMITE as statut_conformite
            with synonyms=('conformité','statut conformité','conforme','non conforme','dérogation','réglementaire')
            comment='Statut de conformité réglementaire (Conforme, Non-conforme, Conforme avec dérogation)',
        QUALITE_DIM.LABORATOIRE_ANALYSE as laboratoire_analyse
            with synonyms=('laboratoire','labo','laboratoire analyse','centre analyse')
            comment='Laboratoire Terranex ayant effectué l analyse',
        QUALITE_DIM.METHODE_ANALYSE as methode_analyse
            with synonyms=('méthode','méthode analyse','chromatographie','technique analyse')
            comment='Méthode d analyse utilisée (GC-MS, GC-FID, GC-TCD)',
        QUALITE_DIM.OPERATEUR_ANALYSE as operateur_analyse
            with synonyms=('opérateur','technicien','analyste','responsable analyse')
            comment='Opérateur ayant réalisé l analyse',
        QUALITE_DIM.COMMENTAIRES as commentaires_analyse
            with synonyms=('commentaires','observations','notes','remarques')
            comment='Commentaires et observations sur l analyse',
        
        -- DIMENSIONS de INJECTION_FACT (IDs et statuts)
        INJECTION_FACT.STATUT_INJECTION as statut_injection
            with synonyms=('statut injection','état injection','statut production','mode injection')
            comment='Statut de l injection (NORMAL, REDUIT, ARRETE)',
        INJECTION_FACT.ID_INJECTION as id_injection
            comment='Identifiant unique de l injection',
        INJECTION_FACT.ID_SITE as id_site_fact
            comment='Référence au site depuis la table de faits',
        INJECTION_FACT.ID_TEMPS as id_temps_fact
            comment='Référence temporelle depuis la table de faits',
        INJECTION_FACT.ID_POSTE_RESEAU as id_poste_reseau_fact
            comment='Référence au poste réseau depuis la table de faits',
        INJECTION_FACT.ID_ANALYSE_QUALITE as id_analyse_qualite_fact
            comment='Référence à l analyse qualité depuis la table de faits'
    )
    metrics (
        -- Métrique principale existante
        INJECTION_FACT.ENERGIE_TOTALE as SUM(energie_injectee_mwh)
            comment='Énergie totale de biométhane injectée en MWh - KPI principal Terranex',
        
        -- Métriques additionnelles
        INJECTION_FACT.ENERGIE_MOYENNE as AVG(energie_injectee_mwh)
            comment='Énergie moyenne par injection en MWh',
        INJECTION_FACT.VOLUME_TOTAL as SUM(volume_injecte_m3)
            comment='Volume total de biométhane injecté en mètres cubes',
        INJECTION_FACT.VOLUME_MOYEN as AVG(volume_injecte_m3)
            comment='Volume moyen par injection en mètres cubes',
        INJECTION_FACT.DEBIT_MOYEN as AVG(debit_moyen_m3_h)
            comment='Débit moyen d injection en m³/h',
        INJECTION_FACT.NOMBRE_INJECTIONS as COUNT(*)
            comment='Nombre total d injections réalisées',
        
        -- Métriques de disponibilité
        INJECTION_FACT.TAUX_DISPONIBILITE as (COUNT(CASE WHEN statut_injection = 'NORMAL' THEN 1 END) * 100.0 / COUNT(*))
            comment='Taux de disponibilité en pourcentage (injections normales / total)',
        INJECTION_FACT.NOMBRE_ARRETS as COUNT(CASE WHEN statut_injection = 'ARRETE' THEN 1 END)
            comment='Nombre d arrêts d injection',
        
        -- Métriques de capacité
        SITE_DIM.CAPACITE_TOTALE as SUM(capacite_nominale_mwh_jour)
            comment='Capacité totale de tous les sites en MWh/jour',
        SITE_DIM.CAPACITE_MOYENNE as AVG(capacite_nominale_mwh_jour)
            comment='Capacité moyenne des sites en MWh/jour',
        SITE_DIM.NOMBRE_SITES as COUNT(DISTINCT nom_site)
            comment='Nombre de sites de production distincts',
        
        -- Métriques réseau
        RESEAU_DIM.CAPACITE_RESEAU_TOTALE as SUM(capacite_injection_max_nm3_h)
            comment='Capacité totale du réseau en Nm³/h',
        RESEAU_DIM.NOMBRE_POSTES as COUNT(DISTINCT nom_poste_injection)
            comment='Nombre de postes d injection distincts',
        
        -- Métriques qualité
        QUALITE_DIM.PCS_MOYEN as AVG(pcs_kwh_m3)
            comment='Pouvoir Calorifique Supérieur moyen en kWh/m³',
        QUALITE_DIM.WOBBE_MOYEN as AVG(wobbe_index)
            comment='Indice de Wobbe moyen',
        QUALITE_DIM.H2S_MOYEN as AVG(teneur_h2s_ppm)
            comment='Teneur moyenne en H2S en ppm',
        QUALITE_DIM.CO2_MOYEN as AVG(teneur_co2_pourcentage)
            comment='Teneur moyenne en CO2 en pourcentage',
        QUALITE_DIM.TAUX_CONFORMITE as (COUNT(CASE WHEN statut_conformite = 'Conforme' THEN 1 END) * 100.0 / COUNT(*))
            comment='Taux de conformité des analyses en pourcentage'
    )
    comment='Vue sémantique complète pour l analyse de la production de biométhane Terranex - Version générée automatiquement avec suffixe _CODE_GENERATED';

-- Vérification de la création
SHOW SEMANTIC VIEWS LIKE '%CODE_GENERATED%';

SELECT 'Vue sémantique NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED créée avec succès !' AS status;
