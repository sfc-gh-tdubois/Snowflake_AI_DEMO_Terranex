-- ========================================================================
-- Vue Sémantique Terranex - Production de Biométhane (CODE GENERATED)
-- Vue complète pour analyses en langage naturel avec Cortex Analyst
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

CREATE OR REPLACE SEMANTIC VIEW SF_AI_DEMO.DEMO_SCHEMA.NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED
    tables (
        -- Table de faits centrale
        INJECTIONS as INJECTION_FACT primary key (ID_INJECTION) 
            with synonyms=('injections biométhane','production gaz','injections réseau','données production') 
            comment='Données factuelles d''injection de biométhane sur le réseau Terranex',
        
        -- Dimensions métier
        SITES as SITE_DIM primary key (ID_SITE) 
            with synonyms=('sites production','unités méthanisation','installations biométhane','sites producteurs') 
            comment='Sites de production de biométhane avec caractéristiques techniques',
            
        CALENDRIER as TEMPS_DIM primary key (ID_TEMPS) 
            with synonyms=('temps','dates','calendrier','période','temporalité') 
            comment='Dimension temporelle avec jours fériés français et métadonnées calendaires',
            
        RESEAU as RESEAU_DIM primary key (ID_POSTE_RESEAU) 
            with synonyms=('réseau transport','postes injection','infrastructure réseau','points injection') 
            comment='Postes d''injection sur le réseau de transport de gaz Terranex',
            
        QUALITE as QUALITE_DIM primary key (ID_ANALYSE_QUALITE) 
            with synonyms=('analyses qualité','contrôle qualité','chromatographie','conformité gaz') 
            comment='Analyses de qualité du biométhane avec paramètres réglementaires'
    )
    relationships (
        -- Relations entre faits et dimensions
        INJECTIONS_TO_SITES as INJECTIONS(ID_SITE) references SITES(ID_SITE),
        INJECTIONS_TO_CALENDRIER as INJECTIONS(ID_TEMPS) references CALENDRIER(ID_TEMPS),
        INJECTIONS_TO_RESEAU as INJECTIONS(ID_POSTE_RESEAU) references RESEAU(ID_POSTE_RESEAU),
        INJECTIONS_TO_QUALITE as INJECTIONS(ID_ANALYSE_QUALITE) references QUALITE(ID_ANALYSE_QUALITE)
    )
    facts (
        -- Métriques principales de production
        INJECTIONS.VOLUME_INJECTE_M3 as volume_m3 
            comment='Volume de biométhane injecté en mètres cubes',
        INJECTIONS.ENERGIE_INJECTEE_MWH as energie_mwh 
            comment='Énergie de biométhane injectée en mégawattheure - KPI principal Terranex',
        INJECTIONS.DEBIT_MOYEN_M3_H as debit_m3_h 
            comment='Débit moyen d''injection en mètres cubes par heure',
        INJECTIONS.PRESSION_INJECTION_BAR as pression_bar 
            comment='Pression d''injection en bars',
        INJECTIONS.TEMPERATURE_GAZ_CELSIUS as temperature_celsius 
            comment='Température du gaz injecté en degrés Celsius',
        INJECTIONS.DUREE_INJECTION_MINUTES as duree_minutes 
            comment='Durée de l''injection en minutes',
        
        -- Compteurs pour analyses
        INJECTIONS.INJECTION_RECORD as 1 
            comment='Compteur d''injections pour analyses de fréquence'
    )
    dimensions (
        -- Dimensions temporelles enrichies
        CALENDRIER.DATE_COMPLETE as date 
            with synonyms=('date','jour','date injection','date production') 
            comment='Date complète de l''injection',
        CALENDRIER.ANNEE as annee 
            with synonyms=('année','year','exercice') 
            comment='Année de l''injection',
        CALENDRIER.TRIMESTRE as trimestre 
            with synonyms=('trimestre','quarter','T1','T2','T3','T4','saison') 
            comment='Trimestre de l''injection (T1=hiver, T2=printemps, T3=été, T4=automne)',
        CALENDRIER.MOIS_NOM as mois 
            with synonyms=('mois','month','mois nom','période mensuelle') 
            comment='Nom du mois en français',
        CALENDRIER.SEMAINE_NUMERO as semaine 
            with synonyms=('semaine','week','numéro semaine','semaine année') 
            comment='Numéro de la semaine dans l''année',
        CALENDRIER.JOUR_DE_LA_SEMAINE as jour_semaine 
            with synonyms=('jour semaine','weekday','lundi','mardi','mercredi','jeudi','vendredi','samedi','dimanche') 
            comment='Jour de la semaine en français',
        CALENDRIER.EST_FERIE as est_ferie 
            with synonyms=('jour férié','ferie','holiday','jour chômé','férié') 
            comment='Indicateur si le jour est un jour férié français',
        CALENDRIER.NOM_FERIE as nom_ferie 
            with synonyms=('nom férié','fête','holiday name','jour férié nom') 
            comment='Nom du jour férié français',
        
        -- Dimensions sites de production
        SITES.ID_SITE as site_id 
            comment='Identifiant unique du site de production',
        SITES.NOM_SITE as site_nom 
            with synonyms=('site','nom site','installation','unité production','site production') 
            comment='Nom du site de production de biométhane',
        SITES.ID_PRODUCTEUR as producteur_id 
            comment='Identifiant du producteur exploitant',
        SITES.NOM_PRODUCTEUR as producteur_nom 
            with synonyms=('producteur','exploitant','entreprise','société','opérateur') 
            comment='Nom de l''entreprise qui exploite le site',
        SITES.TECHNOLOGIE_PRODUCTION as technologie 
            with synonyms=('technologie','procédé','tech','méthode production','type production') 
            comment='Technologie de production utilisée (méthanisation, pyrogazéification, etc.)',
        SITES.TYPE_INTRANTS as intrants 
            with synonyms=('intrants','matières premières','substrats','déchets','biomasse','matière organique') 
            comment='Types d''intrants utilisés pour la production',
        SITES.CAPACITE_NOMINALE_MWH_JOUR as capacite_nominale 
            with synonyms=('capacité','capacité nominale','puissance','capacité max','capacité théorique') 
            comment='Capacité de production nominale du site en MWh par jour',
        SITES.DATE_MISE_EN_SERVICE as date_service 
            with synonyms=('mise en service','démarrage','date démarrage','mise en marche') 
            comment='Date de mise en service du site',
        SITES.REGION as region 
            with synonyms=('région','zone géographique','territoire','secteur géographique') 
            comment='Région administrative française du site',
        SITES.DEPARTEMENT as departement 
            with synonyms=('département','dept','département français') 
            comment='Département français du site',
        SITES.CODE_POSTAL as code_postal 
            with synonyms=('code postal','CP','postal','zip') 
            comment='Code postal du site',
        SITES.STATUT_OPERATIONNEL as statut_site 
            with synonyms=('statut site','état site','statut opérationnel','disponibilité site') 
            comment='Statut opérationnel du site (ACTIF, MAINTENANCE, ARRETE)',
        SITES.COORDONNEES_GPS as gps_site 
            with synonyms=('GPS','coordonnées','géolocalisation','latitude longitude') 
            comment='Coordonnées GPS du site (latitude,longitude)',
        
        -- Dimensions réseau de transport
        RESEAU.ID_POSTE_RESEAU as poste_id 
            comment='Identifiant unique du poste d''injection réseau',
        RESEAU.NOM_POSTE_INJECTION as poste_nom 
            with synonyms=('poste','poste injection','point injection','infrastructure','nom poste') 
            comment='Nom du poste d''injection sur le réseau Terranex',
        RESEAU.NIVEAU_PRESSION_BAR as pression_reseau 
            with synonyms=('pression','pression réseau','niveau pression','bars','pression bar') 
            comment='Niveau de pression du réseau à ce poste (40 bar = MP, 67 bar = HP)',
        RESEAU.RESPONSABLE_EXPLOITATION_RESEAU as equipe_reseau 
            with synonyms=('équipe','responsable','exploitation','équipe exploitation','responsable réseau') 
            comment='Équipe ou personne responsable de l''exploitation de ce poste',
        RESEAU.ZONE_GEOGRAPHIQUE_RESEAU as zone_reseau 
            with synonyms=('zone réseau','zone géographique','secteur réseau','territoire réseau') 
            comment='Zone géographique de découpage interne du réseau Terranex',
        RESEAU.TYPE_POSTE as type_poste 
            with synonyms=('type poste','catégorie poste','classification poste') 
            comment='Type technique du poste (Injection HP, MP, THT, Test, Expérimentale)',
        RESEAU.CAPACITE_INJECTION_MAX_NM3_H as capacite_reseau 
            with synonyms=('capacité réseau','capacité injection','débit max','capacité poste') 
            comment='Capacité maximale d''injection du poste en Nm³/h',
        RESEAU.STATUT_OPERATIONNEL as statut_poste 
            with synonyms=('statut poste','état poste','disponibilité poste','statut réseau') 
            comment='Statut opérationnel du poste réseau',
        
        -- Dimensions qualité du gaz
        QUALITE.TIMESTAMP_ANALYSE as timestamp_qualite 
            with synonyms=('date analyse','heure analyse','moment analyse','timestamp') 
            comment='Date et heure précise de l''analyse chromatographique',
        QUALITE.PCS_KWH_M3 as pcs 
            with synonyms=('PCS','pouvoir calorifique','pouvoir calorifique supérieur','énergie','kWh') 
            comment='Pouvoir Calorifique Supérieur en kWh/m³ - crucial pour conversion volume/énergie',
        QUALITE.WOBBE_INDEX as wobbe 
            with synonyms=('Wobbe','indice Wobbe','interchangeabilité','index Wobbe') 
            comment='Indice de Wobbe pour l''interchangeabilité des gaz',
        QUALITE.TENEUR_H2S_PPM as h2s 
            with synonyms=('H2S','sulfure hydrogène','teneur H2S','ppm H2S','soufre') 
            comment='Teneur en sulfure d''hydrogène en ppm - paramètre toxique réglementé',
        QUALITE.TENEUR_CO2_POURCENTAGE as co2 
            with synonyms=('CO2','dioxyde carbone','teneur CO2','pourcentage CO2','carbone') 
            comment='Teneur en dioxyde de carbone en pourcentage',
        QUALITE.STATUT_CONFORMITE as conformite 
            with synonyms=('conformité','statut conformité','conforme','non conforme','dérogation','réglementaire') 
            comment='Statut de conformité réglementaire (Conforme, Non-conforme, Conforme avec dérogation)',
        QUALITE.LABORATOIRE_ANALYSE as laboratoire 
            with synonyms=('laboratoire','labo','laboratoire analyse','centre analyse') 
            comment='Laboratoire Terranex ayant effectué l''analyse',
        QUALITE.METHODE_ANALYSE as methode 
            with synonyms=('méthode','méthode analyse','chromatographie','technique analyse') 
            comment='Méthode d''analyse utilisée (GC-MS, GC-FID, GC-TCD)',
        QUALITE.OPERATEUR_ANALYSE as operateur 
            with synonyms=('opérateur','technicien','analyste','responsable analyse') 
            comment='Opérateur ayant réalisé l''analyse',
        
        -- Dimensions dérivées des faits
        INJECTIONS.STATUT_INJECTION as statut_injection 
            with synonyms=('statut injection','état injection','statut production','mode injection') 
            comment='Statut de l''injection (NORMAL, REDUIT, ARRETE)',
        INJECTIONS.ID_INJECTION as injection_id 
            comment='Identifiant unique de l''injection',
        INJECTIONS.ID_SITE as site_id_fact 
            comment='Référence au site depuis la table de faits',
        INJECTIONS.ID_TEMPS as temps_id_fact 
            comment='Référence temporelle depuis la table de faits',
        INJECTIONS.ID_POSTE_RESEAU as poste_id_fact 
            comment='Référence au poste réseau depuis la table de faits',
        INJECTIONS.ID_ANALYSE_QUALITE as qualite_id_fact 
            comment='Référence à l''analyse qualité depuis la table de faits'
    )
    metrics (
        -- Métriques énergétiques principales
        INJECTIONS.ENERGIE_TOTALE as SUM(injections.energie_mwh) 
            comment='Énergie totale de biométhane injectée en MWh - KPI principal Terranex',
        INJECTIONS.ENERGIE_MOYENNE as AVG(injections.energie_mwh) 
            comment='Énergie moyenne par injection en MWh',
        INJECTIONS.ENERGIE_MAXIMALE as MAX(injections.energie_mwh) 
            comment='Énergie maximale injectée en une fois en MWh',
        INJECTIONS.ENERGIE_MINIMALE as MIN(injections.energie_mwh) 
            comment='Énergie minimale injectée en MWh',
        
        -- Métriques volumétriques
        INJECTIONS.VOLUME_TOTAL as SUM(injections.volume_m3) 
            comment='Volume total de biométhane injecté en mètres cubes',
        INJECTIONS.VOLUME_MOYEN as AVG(injections.volume_m3) 
            comment='Volume moyen par injection en mètres cubes',
        INJECTIONS.VOLUME_MAXIMAL as MAX(injections.volume_m3) 
            comment='Volume maximal injecté en une fois en mètres cubes',
        
        -- Métriques de débit
        INJECTIONS.DEBIT_TOTAL as SUM(injections.debit_m3_h) 
            comment='Débit total cumulé en m³/h',
        INJECTIONS.DEBIT_MOYEN as AVG(injections.debit_m3_h) 
            comment='Débit moyen d''injection en m³/h',
        INJECTIONS.DEBIT_MAXIMAL as MAX(injections.debit_m3_h) 
            comment='Débit maximal atteint en m³/h',
        
        -- Métriques de performance opérationnelle
        INJECTIONS.NOMBRE_INJECTIONS as COUNT(injections.injection_record) 
            comment='Nombre total d''injections réalisées',
        INJECTIONS.TAUX_DISPONIBILITE as (COUNT(CASE WHEN injections.statut_injection = 'NORMAL' THEN 1 END) * 100.0 / COUNT(injections.injection_record)) 
            comment='Taux de disponibilité en pourcentage (injections normales / total)',
        INJECTIONS.NOMBRE_ARRETS as COUNT(CASE WHEN injections.statut_injection = 'ARRETE' THEN 1 END) 
            comment='Nombre d''arrêts d''injection',
        INJECTIONS.NOMBRE_REDUCTIONS as COUNT(CASE WHEN injections.statut_injection = 'REDUIT' THEN 1 END) 
            comment='Nombre d''injections en mode réduit',
        
        -- Métriques de température et pression
        INJECTIONS.TEMPERATURE_MOYENNE as AVG(injections.temperature_celsius) 
            comment='Température moyenne du gaz injecté en °C',
        INJECTIONS.PRESSION_MOYENNE as AVG(injections.pression_bar) 
            comment='Pression moyenne d''injection en bars',
        
        -- Métriques de capacité et utilisation
        SITES.CAPACITE_TOTALE_SITES as SUM(sites.capacite_nominale) 
            comment='Capacité totale de tous les sites en MWh/jour',
        SITES.CAPACITE_MOYENNE_SITES as AVG(sites.capacite_nominale) 
            comment='Capacité moyenne des sites en MWh/jour',
        SITES.NOMBRE_SITES as COUNT(DISTINCT sites.site_id) 
            comment='Nombre de sites de production distincts',
        SITES.NOMBRE_PRODUCTEURS as COUNT(DISTINCT sites.producteur_id) 
            comment='Nombre de producteurs distincts',
        
        -- Métriques réseau
        RESEAU.CAPACITE_TOTALE_RESEAU as SUM(reseau.capacite_reseau) 
            comment='Capacité totale du réseau en Nm³/h',
        RESEAU.NOMBRE_POSTES as COUNT(DISTINCT reseau.poste_id) 
            comment='Nombre de postes d''injection distincts',
        RESEAU.NOMBRE_ZONES as COUNT(DISTINCT reseau.zone_reseau) 
            comment='Nombre de zones géographiques réseau distinctes',
        
        -- Métriques qualité
        QUALITE.NOMBRE_ANALYSES as COUNT(DISTINCT qualite.id_analyse_qualite) 
            comment='Nombre d''analyses de qualité effectuées',
        QUALITE.PCS_MOYEN as AVG(qualite.pcs_kwh_m3) 
            comment='Pouvoir Calorifique Supérieur moyen en kWh/m³',
        QUALITE.WOBBE_MOYEN as AVG(qualite.wobbe_index) 
            comment='Indice de Wobbe moyen',
        QUALITE.H2S_MOYEN as AVG(qualite.teneur_h2s_ppm) 
            comment='Teneur moyenne en H2S en ppm',
        QUALITE.CO2_MOYEN as AVG(qualite.teneur_co2_pourcentage) 
            comment='Teneur moyenne en CO2 en pourcentage',
        QUALITE.TAUX_CONFORMITE as (COUNT(CASE WHEN qualite.statut_conformite = 'Conforme' THEN 1 END) * 100.0 / COUNT(qualite.id_analyse_qualite)) 
            comment='Taux de conformité des analyses en pourcentage',
        QUALITE.NOMBRE_NON_CONFORMES as COUNT(CASE WHEN qualite.statut_conformite = 'Non-conforme' THEN 1 END) 
            comment='Nombre d''analyses non-conformes',
        QUALITE.NOMBRE_DEROGATIONS as COUNT(CASE WHEN qualite.statut_conformite = 'Conforme avec dérogation' THEN 1 END) 
            comment='Nombre d''analyses avec dérogation'
    )
    comment='Vue sémantique complète pour l''analyse de la production de biométhane Terranex - Permet des requêtes en langage naturel sur tous les aspects opérationnels, techniques et réglementaires'
    with extension (CA='{
        "tables": [
            {
                "name": "INJECTIONS",
                "dimensions": [
                    {"name": "INJECTION_ID"},
                    {"name": "SITE_ID_FACT"},
                    {"name": "TEMPS_ID_FACT"},
                    {"name": "POSTE_ID_FACT"},
                    {"name": "QUALITE_ID_FACT"},
                    {"name": "STATUT_INJECTION", "sample_values": ["NORMAL", "REDUIT", "ARRETE"]}
                ],
                "facts": [
                    {"name": "VOLUME_M3"},
                    {"name": "ENERGIE_MWH"},
                    {"name": "DEBIT_M3_H"},
                    {"name": "PRESSION_BAR"},
                    {"name": "TEMPERATURE_CELSIUS"},
                    {"name": "INJECTION_RECORD"}
                ],
                "metrics": [
                    {"name": "ENERGIE_TOTALE"},
                    {"name": "ENERGIE_MOYENNE"},
                    {"name": "VOLUME_TOTAL"},
                    {"name": "VOLUME_MOYEN"},
                    {"name": "DEBIT_MOYEN"},
                    {"name": "NOMBRE_INJECTIONS"},
                    {"name": "TAUX_DISPONIBILITE"}
                ]
            },
            {
                "name": "SITES",
                "dimensions": [
                    {"name": "SITE_ID"},
                    {"name": "SITE_NOM", "sample_values": ["Toulouse Méthan", "Normandie BioGaz", "Rhône BioGaz"]},
                    {"name": "PRODUCTEUR_ID"},
                    {"name": "PRODUCTEUR_NOM", "sample_values": ["Occitanie BioGas", "Normandie Méthanisation", "Rhône-Alpes Energies"]},
                    {"name": "TECHNOLOGIE", "sample_values": ["Méthanisation voie liquide", "Méthanisation voie sèche", "Pyrogazéification"]},
                    {"name": "INTRANTS", "sample_values": ["Déchets agricoles, CIVE", "Résidus viticoles", "Déchets forestiers"]},
                    {"name": "CAPACITE_NOMINALE"},
                    {"name": "DATE_SERVICE"},
                    {"name": "REGION", "sample_values": ["Hauts-de-France", "Auvergne-Rhône-Alpes", "Occitanie"]},
                    {"name": "DEPARTEMENT", "sample_values": ["Pas-de-Calais", "Rhône", "Haute-Garonne"]},
                    {"name": "STATUT_SITE", "sample_values": ["ACTIF", "MAINTENANCE", "ARRETE"]}
                ]
            },
            {
                "name": "CALENDRIER",
                "dimensions": [
                    {"name": "DATE", "sample_values": ["2025-01-01", "2025-06-15", "2025-12-25"]},
                    {"name": "ANNEE", "sample_values": ["2020", "2023", "2025"]},
                    {"name": "TRIMESTRE", "sample_values": ["T1", "T2", "T3", "T4"]},
                    {"name": "MOIS", "sample_values": ["Janvier", "Juin", "Décembre"]},
                    {"name": "JOUR_SEMAINE", "sample_values": ["Lundi", "Mercredi", "Vendredi"]},
                    {"name": "EST_FERIE", "sample_values": ["true", "false"]},
                    {"name": "NOM_FERIE", "sample_values": ["Jour de l An", "Fête Nationale", "Noël"]}
                ]
            },
            {
                "name": "RESEAU",
                "dimensions": [
                    {"name": "POSTE_ID"},
                    {"name": "POSTE_NOM", "sample_values": ["POSTE_TOULOUSE_METROPOLE", "POSTE_PARIS_PERIPHERIE_EST", "POSTE_LYON_CONFLUENCE"]},
                    {"name": "PRESSION_RESEAU", "sample_values": ["40.0", "67.0"]},
                    {"name": "EQUIPE_RESEAU", "sample_values": ["Equipe Exploitation Sud", "Equipe Exploitation Nord", "Equipe RD Terranex"]},
                    {"name": "ZONE_RESEAU", "sample_values": ["Zone Sud", "Zone Nord", "Zone Pilote"]},
                    {"name": "TYPE_POSTE", "sample_values": ["Injection HP", "Injection MP", "Injection THT"]},
                    {"name": "STATUT_POSTE", "sample_values": ["ACTIF", "MAINTENANCE", "ARRETE"]}
                ]
            },
            {
                "name": "QUALITE",
                "dimensions": [
                    {"name": "TIMESTAMP_QUALITE"},
                    {"name": "PCS", "sample_values": ["10.85", "10.92", "10.68"]},
                    {"name": "WOBBE", "sample_values": ["13.2", "13.4", "12.8"]},
                    {"name": "H2S", "sample_values": ["2.1", "1.8", "8.9"]},
                    {"name": "CO2", "sample_values": ["1.8", "2.1", "5.8"]},
                    {"name": "CONFORMITE", "sample_values": ["Conforme", "Non-conforme", "Conforme avec dérogation"]},
                    {"name": "LABORATOIRE", "sample_values": ["Labo Terranex Nord", "Labo Terranex Sud", "Labo Terranex Est"]},
                    {"name": "METHODE", "sample_values": ["Chromatographie GC-MS", "Chromatographie GC-FID", "Chromatographie GC-TCD"]}
                ]
            }
        ],
        "relationships": [
            {"name": "INJECTIONS_TO_SITES", "relationship_type": "many_to_one"},
            {"name": "INJECTIONS_TO_CALENDRIER", "relationship_type": "many_to_one"},
            {"name": "INJECTIONS_TO_RESEAU", "relationship_type": "many_to_one"},
            {"name": "INJECTIONS_TO_QUALITE", "relationship_type": "many_to_one"}
        ],
        "verified_queries": [
            {
                "name": "Production mensuelle par région",
                "question": "Quelle est la production mensuelle de biométhane par région cette année ?",
                "sql": "SELECT s.region, t.mois, SUM(i.energie_mwh) as energie_totale FROM injections i JOIN sites s ON i.site_id_fact = s.site_id JOIN calendrier t ON i.temps_id_fact = t.id_temps WHERE t.annee = 2025 GROUP BY s.region, t.mois ORDER BY energie_totale DESC",
                "use_as_onboarding_question": true,
                "verified_by": "Thomas Dubois",
                "verified_at": 1727077200
            },
            {
                "name": "Sites les plus performants",
                "question": "Quels sont les sites de production les plus performants en termes d énergie injectée ?",
                "sql": "SELECT s.site_nom, s.region, SUM(i.energie_mwh) as energie_totale, AVG(i.energie_mwh) as energie_moyenne FROM injections i JOIN sites s ON i.site_id_fact = s.site_id GROUP BY s.site_nom, s.region ORDER BY energie_totale DESC LIMIT 10",
                "use_as_onboarding_question": true,
                "verified_by": "Thomas Dubois", 
                "verified_at": 1727077200
            },
            {
                "name": "Impact jours fériés sur production",
                "question": "Quel est l impact des jours fériés sur notre production de biométhane ?",
                "sql": "SELECT t.est_ferie, COUNT(i.injection_record) as nb_injections, AVG(i.energie_mwh) as energie_moyenne, SUM(i.energie_mwh) as energie_totale FROM injections i JOIN calendrier t ON i.temps_id_fact = t.id_temps GROUP BY t.est_ferie",
                "use_as_onboarding_question": false,
                "verified_by": "Thomas Dubois",
                "verified_at": 1727077200
            },
            {
                "name": "Analyses qualité non-conformes",
                "question": "Quelles sont les analyses de qualité non-conformes et leurs causes ?",
                "sql": "SELECT q.conformite, q.laboratoire, AVG(q.h2s) as h2s_moyen, AVG(q.co2) as co2_moyen, COUNT(*) as nb_analyses FROM qualite q WHERE q.conformite != ''Conforme'' GROUP BY q.conformite, q.laboratoire",
                "use_as_onboarding_question": false,
                "verified_by": "Thomas Dubois",
                "verified_at": 1727077200
            },
            {
                "name": "Utilisation capacité par technologie",
                "question": "Quel est le taux d utilisation des capacités par technologie de production ?",
                "sql": "SELECT s.technologie, COUNT(i.injection_record) as nb_injections, SUM(i.energie_mwh) as energie_reelle, SUM(s.capacite_nominale) * 365 as capacite_theorique_annuelle, ROUND((SUM(i.energie_mwh) / (SUM(s.capacite_nominale) * 365)) * 100, 2) as taux_utilisation_pct FROM injections i JOIN sites s ON i.site_id_fact = s.site_id JOIN calendrier t ON i.temps_id_fact = t.id_temps WHERE t.annee = 2024 GROUP BY s.technologie ORDER BY taux_utilisation_pct DESC",
                "use_as_onboarding_question": true,
                "verified_by": "Thomas Dubois",
                "verified_at": 1727077200
            }
        ],
        "custom_instructions": "- Toujours utiliser les métriques énergétiques (MWh) comme KPI principal pour Terranex\\n- Les analyses de qualité ne sont disponibles que pour environ 1% des injections\\n- Tenir compte des variations saisonnières dans les analyses de tendances\\n- Les jours fériés français impactent significativement la production\\n- Distinguer les différents niveaux de pression réseau (MP=40 bar, HP=67 bar, THT=très haute tension)\\n- Les sites ont des dates de mise en service différentes, donc ajuster les comparaisons historiques\\n- Privilégier les analyses par région pour Terranex (ex-GRT Gaz territorial)"
    }');

-- Commentaires sur la vue sémantique
COMMENT ON VIEW NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED IS 'Vue sémantique complète pour l''analyse de la production de biométhane Terranex - Optimisée pour Cortex Analyst et requêtes en langage naturel. Couvre production, qualité, réseau et aspects réglementaires sur la période 2020-2025. Version générée automatiquement.';

-- Vérification de la vue créée
SHOW SEMANTIC VIEWS LIKE 'TERRANEX%';

SELECT 'Vue sémantique NATRAN_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED créée avec succès !' AS status;
