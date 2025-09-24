-- ========================================================================
-- Vue Sémantique Terranex - terranex_biomethan_semantic_view
-- Version basée sur la syntaxe qui fonctionne dans demo_setup.sql
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

create or replace semantic view SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_SEMANTIC_VIEW
    tables (
        INJECTIONS as INJECTION_FACT primary key (ID_INJECTION) with synonyms=('injections biométhane','production gaz','injections réseau','données production') comment='Données factuelles d''injection de biométhane sur le réseau Terranex',
        SITES as SITE_DIM primary key (ID_SITE) with synonyms=('sites production','unités méthanisation','installations biométhane','sites producteurs') comment='Sites de production de biométhane avec caractéristiques techniques',
        CALENDRIER as TEMPS_DIM primary key (ID_TEMPS) with synonyms=('temps','dates','calendrier','période','temporalité') comment='Dimension temporelle avec jours fériés français et métadonnées calendaires',
        RESEAU as RESEAU_DIM primary key (ID_POSTE_RESEAU) with synonyms=('réseau transport','postes injection','infrastructure réseau','points injection') comment='Postes d''injection sur le réseau de transport de gaz Terranex',
        QUALITE as QUALITE_DIM primary key (ID_ANALYSE_QUALITE) with synonyms=('analyses qualité','contrôle qualité','chromatographie','conformité gaz') comment='Analyses de qualité du biométhane avec paramètres réglementaires'
    )
    relationships (
        INJECTIONS_TO_SITES as INJECTIONS(ID_SITE) references SITES(ID_SITE),
        INJECTIONS_TO_CALENDRIER as INJECTIONS(ID_TEMPS) references CALENDRIER(ID_TEMPS),
        INJECTIONS_TO_RESEAU as INJECTIONS(ID_POSTE_RESEAU) references RESEAU(ID_POSTE_RESEAU),
        INJECTIONS_TO_QUALITE as INJECTIONS(ID_ANALYSE_QUALITE) references QUALITE(ID_ANALYSE_QUALITE)
    )
    facts (
        INJECTIONS.ENERGIE_INJECTEE_MWH as energie_mwh comment='Énergie de biométhane injectée en mégawattheure - KPI principal Terranex',
        INJECTIONS.VOLUME_INJECTE_M3 as volume_m3 comment='Volume de biométhane injecté en mètres cubes',
        INJECTIONS.DEBIT_MOYEN_M3_H as debit_m3_h comment='Débit moyen d''injection en mètres cubes par heure',
        INJECTIONS.PRESSION_INJECTION_BAR as pression_bar comment='Pression d''injection en bars',
        INJECTIONS.TEMPERATURE_GAZ_CELSIUS as temperature_celsius comment='Température du gaz injecté en degrés Celsius',
        INJECTIONS.DUREE_INJECTION_MINUTES as duree_minutes comment='Durée de l''injection en minutes'
    )
    dimensions (
        CALENDRIER.DATE_COMPLETE as date with synonyms=('date','jour','date injection','date production') comment='Date complète de l''injection',
        CALENDRIER.ANNEE as annee with synonyms=('année','year','exercice') comment='Année de l''injection',
        CALENDRIER.TRIMESTRE as trimestre with synonyms=('trimestre','quarter','T1','T2','T3','T4','saison') comment='Trimestre de l''injection',
        CALENDRIER.MOIS_NOM as mois with synonyms=('mois','month','mois nom','période mensuelle') comment='Nom du mois en français',
        SITES.NOM_SITE as site_nom with synonyms=('site','nom site','installation','unité production','site production') comment='Nom du site de production de biométhane',
        SITES.REGION as region with synonyms=('région','zone géographique','territoire','secteur géographique') comment='Région administrative française du site',
        SITES.TECHNOLOGIE_PRODUCTION as technologie with synonyms=('technologie','procédé','tech','méthode production','type production') comment='Technologie de production utilisée',
        RESEAU.NOM_POSTE_INJECTION as poste_nom with synonyms=('poste','poste injection','point injection','infrastructure','nom poste') comment='Nom du poste d''injection sur le réseau Terranex',
        QUALITE.STATUT_CONFORMITE as conformite with synonyms=('conformité','statut conformité','conforme','non conforme','dérogation','réglementaire') comment='Statut de conformité réglementaire',
        INJECTIONS.STATUT_INJECTION as statut_injection with synonyms=('statut injection','état injection','statut production','mode injection') comment='Statut de l''injection'
    )
    metrics (
        INJECTIONS.ENERGIE_TOTALE as SUM(INJECTIONS.ENERGIE_INJECTEE_MWH) comment='Énergie totale de biométhane injectée en MWh - KPI principal Terranex',
        INJECTIONS.VOLUME_TOTAL as SUM(INJECTIONS.VOLUME_INJECTE_M3) comment='Volume total de biométhane injecté en mètres cubes',
        INJECTIONS.NOMBRE_INJECTIONS as COUNT(1) comment='Nombre total d''injections réalisées'
    )
    comment='Vue sémantique Terranex pour l''analyse de la production de biométhane';

-- Vérifier la création
SELECT 'Vue sémantique TERRANEX_BIOMETHAN_SEMANTIC_VIEW créée avec succès' AS statut;






