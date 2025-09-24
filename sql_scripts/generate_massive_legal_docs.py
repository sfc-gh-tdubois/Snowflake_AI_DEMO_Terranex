#!/usr/bin/env python3
"""
Générateur MASSIF de documents juridiques et réglementaires Terranex
Crée des centaines de documents réalistes pour analyses avancées
"""

import os
from pathlib import Path
from datetime import datetime, timedelta
import random

def create_massive_contracts():
    """Crée des centaines de contrats variés"""
    
    contracts_dir = Path("unstructured_docs/terranex_legal/contrats")
    contracts_dir.mkdir(parents=True, exist_ok=True)
    
    # Base de données élargie des producteurs
    producers = [
        # Existants dans notre modèle
        {"name": "Méthavert Nord", "region": "Hauts-de-France", "capacity": 24.5, "tech": "Méthanisation liquide"},
        {"name": "BioGaz Solutions", "region": "Hauts-de-France", "capacity": 18.2, "tech": "Méthanisation sèche"},
        {"name": "Agri-Energie Picardie", "region": "Hauts-de-France", "capacity": 32.8, "tech": "Méthanisation mélangé"},
        {"name": "Champagne Méthanisation", "region": "Grand Est", "capacity": 15.6, "tech": "Méthanisation liquide"},
        {"name": "Lorraine BioEnergie", "region": "Grand Est", "capacity": 22.1, "tech": "Méthanisation sèche"},
        {"name": "Alsace Renewable", "region": "Grand Est", "capacity": 28.4, "tech": "Pyrogazéification"},
        {"name": "Normandie Méthanisation", "region": "Normandie", "capacity": 35.2, "tech": "Méthanisation liquide"},
        {"name": "Bocage Energies", "region": "Normandie", "capacity": 19.7, "tech": "Méthanisation mélangé"},
        {"name": "Bretagne BioEnergie", "region": "Bretagne", "capacity": 26.3, "tech": "Méthanisation liquide"},
        {"name": "Finistère Energies", "region": "Bretagne", "capacity": 21.9, "tech": "Méthanisation sèche"},
        {"name": "Loire Valley BioGas", "region": "Pays de la Loire", "capacity": 17.8, "tech": "Méthanisation liquide"},
        {"name": "Vendée Renewable", "region": "Pays de la Loire", "capacity": 30.5, "tech": "Méthanisation mélangé"},
        {"name": "Nouvelle-Aquitaine BioGas", "region": "Nouvelle-Aquitaine", "capacity": 23.7, "tech": "Méthanisation liquide"},
        {"name": "Charente Méthanisation", "region": "Nouvelle-Aquitaine", "capacity": 16.4, "tech": "Méthanisation sèche"},
        {"name": "Occitanie BioGas", "region": "Occitanie", "capacity": 41.2, "tech": "Pyrogazéification"},
        {"name": "Languedoc Méthanisation", "region": "Occitanie", "capacity": 20.3, "tech": "Méthanisation liquide"},
        {"name": "Rhône-Alpes Energies", "region": "Auvergne-Rhône-Alpes", "capacity": 33.1, "tech": "Méthanisation mélangé"},
        {"name": "Savoie BioEnergie", "region": "Auvergne-Rhône-Alpes", "capacity": 25.6, "tech": "Méthanisation sèche"},
        {"name": "PACA Méthanisation", "region": "Provence-Alpes-Côte d'Azur", "capacity": 18.9, "tech": "Méthanisation liquide"},
        {"name": "Azur BioEnergie", "region": "Provence-Alpes-Côte d'Azur", "capacity": 22.7, "tech": "Pyrogazéification"},
        
        # Producteurs additionnels pour plus de volume
        {"name": "BioGreen Normandie", "region": "Normandie", "capacity": 14.2, "tech": "Méthanisation liquide"},
        {"name": "EcoGaz Bretagne", "region": "Bretagne", "capacity": 19.5, "tech": "Méthanisation sèche"},
        {"name": "GreenEnergy Loire", "region": "Pays de la Loire", "capacity": 21.8, "tech": "Méthanisation mélangé"},
        {"name": "BioPower Aquitaine", "region": "Nouvelle-Aquitaine", "capacity": 27.3, "tech": "Méthanisation liquide"},
        {"name": "SolarBio Occitanie", "region": "Occitanie", "capacity": 18.7, "tech": "Méthanisation sèche"},
        {"name": "AlpineBio Energie", "region": "Auvergne-Rhône-Alpes", "capacity": 23.4, "tech": "Pyrogazéification"},
        {"name": "MediterBio Gas", "region": "Provence-Alpes-Côte d'Azur", "capacity": 16.8, "tech": "Méthanisation liquide"},
        {"name": "CentralBio France", "region": "Centre-Val de Loire", "capacity": 20.1, "tech": "Méthanisation sèche"},
        {"name": "FrancilieBio", "region": "Ile-de-France", "capacity": 31.5, "tech": "Méthanisation mélangé"},
        {"name": "CorsicaBio Energy", "region": "Corse", "capacity": 12.3, "tech": "Méthanisation liquide"},
    ]
    
    contract_types = [
        {"type": "contrat_raccordement", "description": "Contrat de Raccordement au Réseau"},
        {"type": "contrat_injection", "description": "Contrat d'Injection de Biométhane"},
        {"type": "avenant_capacite", "description": "Avenant de Modification de Capacité"},
        {"type": "accord_qualite", "description": "Accord de Qualité Renforcée"},
        {"type": "convention_maintenance", "description": "Convention de Maintenance Préventive"},
        {"type": "contrat_transport", "description": "Contrat de Transport de Gaz"},
        {"type": "accord_urgence", "description": "Accord de Gestion d'Urgence"},
        {"type": "convention_mesure", "description": "Convention de Comptage et Mesure"},
        {"type": "contrat_equilibrage", "description": "Contrat d'Equilibrage Réseau"},
        {"type": "accord_interconnexion", "description": "Accord d'Interconnexion Régionale"},
    ]
    
    created_files = []
    
    print(f"📋 Génération de {len(producers) * len(contract_types)} contrats...")
    
    for i, producer in enumerate(producers):
        for j, contract_type in enumerate(contract_types):
            # Générer des contrats sur plusieurs années
            for year in [2020, 2021, 2022, 2023, 2024, 2025]:
                contract_id = f"CTR-{year}-{(i*100 + j*10 + year):04d}"
                filename = f"{contract_type['type']}_{producer['name'].replace(' ', '_').replace('-', '_')}_{contract_id}.txt"
                filepath = contracts_dir / filename
                
                # Contenu détaillé du contrat
                content = f"""{contract_type['description'].upper()}
Terranex - Gestionnaire du Réseau de Transport de Gaz

CONTRAT N° : {contract_id}
DATE DE SIGNATURE : {datetime(year, random.randint(1, 12), random.randint(1, 28)).strftime('%d/%m/%Y')}
DURÉE : 15 ans renouvelable
RÉVISION ANNUELLE : Obligatoire selon tarifs CRE

PARTIES :
PARTIE 1 : Terranex (ex-GRT Gaz)
SIRET : 123 456 789 00012
Siège social : 6 rue Condorcet, 75009 Paris
Représentée par : M. Jean MARTIN, Directeur Général

PARTIE 2 : {producer['name']}
Producteur de biométhane agréé
Région d'exploitation : {producer['region']}
Technologie : {producer['tech']}

SITE DE PRODUCTION CONCERNÉ :
- Capacité nominale : {producer['capacity']} MWh/jour
- Capacité maximale autorisée : {producer['capacity'] * 1.2:.1f} MWh/jour
- Technologie de production : {producer['tech']}
- Point d'injection réseau : Déterminé selon étude technique

ARTICLE 1 - OBJET DU CONTRAT
Le présent {contract_type['description'].lower()} définit les conditions techniques, 
commerciales et juridiques pour l'injection de biométhane produit par 
{producer['name']} dans le réseau de transport géré par Terranex.

ARTICLE 2 - SPÉCIFICATIONS TECHNIQUES
2.1 QUALITÉ DU GAZ
- PCS (Pouvoir Calorifique Supérieur) : 10,5 à 11,5 kWh/m³
- Indice de Wobbe : 12,8 à 13,5 MJ/m³ (0°C, 1013,25 mbar)
- Teneur en H2S : ≤ 5 mg/m³ (soit ≤ 3,5 ppm)
- Teneur en CO2 : ≤ 3% molaire
- Teneur en O2 : ≤ 0,01% molaire
- Point de rosée eau : ≤ -5°C à 70 bar

2.2 PRESSION D'INJECTION
- Pression nominale : {40 if random.random() < 0.6 else 67} bar
- Tolérance : ±5% de la pression nominale
- Surpression maximale : +10% (arrêt automatique)

2.3 DÉBIT ET MODULATION
- Débit nominal : {int(producer['capacity'] * 24 * 10.8)} m³/h
- Modulation autorisée : 20% à 100% du débit nominal
- Rampe de montée : maximum 10%/heure
- Préavis modulation > 50% : 4 heures minimum

ARTICLE 3 - OBLIGATIONS QUALITÉ ET PÉNALITÉS
3.1 CONTRÔLES QUALITÉ
- Analyses quotidiennes : PCS, Wobbe, H2S, CO2
- Analyses hebdomadaires : Chromatographie complète
- Analyses mensuelles : Métaux lourds, COV
- Laboratoire agréé : Certification ISO 17025

3.2 PÉNALITÉS NON-CONFORMITÉ
- H2S > 5 ppm : Arrêt immédiat + 500€/heure d'arrêt réseau
- CO2 > 3% : Pénalité 50€/MWh injecté non-conforme
- PCS hors plage : Pénalité 20€/MWh + obligation correction sous 48h
- Non-conformité répétée (>3/mois) : Suspension temporaire 30 jours

3.3 BONUS QUALITÉ EXCEPTIONNELLE
- PCS > 11 kWh/m³ : Bonus 30€/MWh
- H2S < 1 ppm : Bonus 10€/MWh
- Conformité 100% mensuelle : Bonus 500€/mois

ARTICLE 4 - OBLIGATIONS OPÉRATIONNELLES
4.1 DISPONIBILITÉ
- Taux de disponibilité minimal : 95% annuel
- Arrêts programmés : Préavis 15 jours calendaires
- Arrêts d'urgence : Notification immédiate (24h/24)
- Maintenance majeure : Coordination avec planning Terranex

4.2 REPORTING
- Données quotidiennes : Production, qualité, incidents
- Rapport mensuel : Bilan technique et commercial
- Rapport annuel : Performance, investissements, projections
- Transmission : Portail sécurisé Terranex + CRE

ARTICLE 5 - CONDITIONS COMMERCIALES
5.1 TARIFICATION ({year})
- Tarif de base injection : 2,50 €/MWh injecté
- Majoration technologie innovante : +0,50 €/MWh (pyrogazéification)
- Majoration qualité premium : +0,30 €/MWh (PCS > 11)
- Tarif évolutif selon délibérations CRE annuelles

5.2 FACTURATION
- Périodicité : Mensuelle
- Base de calcul : Énergie injectée mesurée au point de livraison
- Délai de paiement : 30 jours date de facture
- Pénalités de retard : 3% par mois de retard

5.3 GARANTIES FINANCIÈRES
- Garantie bancaire : 6 mois de facturation prévisionnelle
- Assurance responsabilité civile : 10 M€ minimum
- Assurance exploitation : Couverture pertes d'exploitation

ARTICLE 6 - GESTION DES INCIDENTS
6.1 CLASSIFICATION
- Incident mineur : Impact < 1 MWh/h, résolution < 4h
- Incident majeur : Impact > 1 MWh/h ou résolution > 4h
- Incident critique : Risque sécurité ou environnemental

6.2 PROCÉDURES D'URGENCE
- Notification Terranex : Immédiate (astreinte 24h/24)
- Arrêt d'urgence : Sous 30 minutes maximum
- Rapport d'incident : Sous 48 heures
- Investigation : Conjointe si incident majeur/critique

6.3 RESPONSABILITÉS
- Incident imputable au producteur : Pénalités selon grille
- Incident imputable à Terranex : Indemnisation intégrale
- Force majeure : Pas d'indemnisation mutuelle
- Faute inexcusable : Résiliation possible

ARTICLE 7 - ÉVOLUTION RÉGLEMENTAIRE
7.1 ADAPTATION AUTOMATIQUE
Le contrat s'adapte automatiquement aux évolutions :
- Délibérations CRE (tarifs, spécifications)
- Normes techniques (AFNOR, ISO, CEN)
- Réglementation européenne (directives gaz)
- Code de l'énergie français

7.2 RÉVISION CONTRACTUELLE
- Révision annuelle obligatoire (avant 31 décembre)
- Révision exceptionnelle si changement réglementaire majeur
- Négociation amiable privilégiée
- Médiation CRE en cas de désaccord

ARTICLE 8 - RÉSILIATION ET LITIGES
8.1 CAUSES DE RÉSILIATION
- Non-respect qualité chronique (>10 incidents/an)
- Défaut de paiement > 90 jours
- Non-conformité sécurité grave
- Cessation d'activité du producteur
- Modification réglementaire incompatible

8.2 PROCÉDURE DE RÉSILIATION
- Mise en demeure préalable (30 jours)
- Période de régularisation (60 jours)
- Résiliation définitive avec préavis (6 mois)
- Liquidation des comptes et garanties

8.3 RÈGLEMENT DES LITIGES
- Médiation préalable obligatoire (CRE ou médiateur agréé)
- Juridiction compétente : Tribunal de commerce de Paris
- Droit applicable : Droit français
- Expertise technique : Organismes agréés CRE

ARTICLE 9 - DISPOSITIONS PARTICULIÈRES
9.1 TECHNOLOGIE {producer['tech'].upper()}
{f'''Spécifications renforcées pour pyrogazéification :
- Analyses COV quotidiennes (6 premiers mois)
- Contrôle métaux lourds hebdomadaire
- Validation organisme tiers mensuelle
- Reporting CRE renforcé''' if 'Pyrogazéification' in producer['tech'] else '''Spécifications standard méthanisation :
- Analyses standard selon procédure PROC-QUAL-001
- Contrôles qualité selon fréquence contractuelle
- Reporting standard Terranex'''}

9.2 DÉVELOPPEMENT FUTUR
- Option d'extension capacité : +20% sans avenant
- Nouveaux points d'injection : Avenant nécessaire
- Technologies complémentaires : Négociation au cas par cas

SIGNATURES :
Terranex : ________________               {producer['name']} : ________________
Jean MARTIN                            [Représentant légal]
Directeur Général

Date : {datetime(year, random.randint(1, 12), random.randint(1, 28)).strftime('%d/%m/%Y')}
Lieu : Paris

ANNEXES CONTRACTUELLES :
- Annexe 1 : Spécifications techniques détaillées
- Annexe 2 : Procédures opérationnelles
- Annexe 3 : Grille tarifaire et pénalités
- Annexe 4 : Plan du point d'injection
- Annexe 5 : Protocoles d'urgence
- Annexe 6 : Modèles de reporting

RÉFÉRENCES RÉGLEMENTAIRES :
- Code de l'énergie, articles L.452-1 à L.452-5
- Délibération CRE {year}-001 du 15/01/{year}
- Norme NF EN 16723-1 (spécifications biométhane)
- Arrêté du 23/11/2011 (qualité gaz naturel)

Document généré le : {datetime.now().strftime('%d/%m/%Y %H:%M')}
Version : {year}.{random.randint(1, 5)}
"""
                
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(content)
                
                created_files.append(filepath)
    
    return created_files

def create_massive_procedures():
    """Crée de nombreuses procédures internes détaillées"""
    
    procedures_dir = Path("unstructured_docs/terranex_legal/procedures_internes")
    procedures_dir.mkdir(parents=True, exist_ok=True)
    
    procedures = [
        {
            "code": "PROC-QUAL-001",
            "title": "Gestion des Non-Conformités Qualité H2S",
            "category": "Qualité",
            "content": """PROCÉDURE INTERNE Terranex
Gestion Spécifique des Non-Conformités H2S

RÉFÉRENCE : PROC-QUAL-001
VERSION : 3.5
DATE : 15/09/2025
RESPONSABLE : Direction Technique

1. SEUILS CRITIQUES H2S
- Seuil d'alerte : 3 ppm (surveillance renforcée)
- Seuil de dépassement : 5 ppm (arrêt injection)
- Seuil critique : 10 ppm (arrêt réseau zone)
- Seuil d'urgence : 20 ppm (évacuation site)

2. ACTIONS AUTOMATISÉES
2.1 DÉTECTION CONTINUE
- Analyseurs en ligne : Mesure toutes les 15 minutes
- Seuil d'alerte 3 ppm : Alerte automatique équipe technique
- Seuil 5 ppm : Arrêt automatique injection (valve sécurité)
- Double contrôle : Analyse laboratoire sous 2 heures

2.2 NOTIFICATIONS AUTOMATIQUES
- SMS équipe technique : Immédiat
- Email direction : Sous 15 minutes
- Notification producteur : Sous 30 minutes
- Alerte CRE : Si arrêt > 4 heures

3. PROCÉDURE DE REMISE EN SERVICE
3.1 ANALYSE DE CAUSE RACINE
- Investigation équipe technique producteur
- Vérification système désulfuration
- Contrôle qualité intrants
- Validation procédé de production

3.2 TESTS DE REMISE EN SERVICE
- 3 analyses consécutives conformes (< 3 ppm)
- Test injection débit réduit (25% nominal)
- Surveillance renforcée 48 heures
- Validation finale direction technique Terranex

4. PÉNALITÉS ET INDEMNISATIONS
- H2S 5-10 ppm : 500€/heure + coûts analyse
- H2S > 10 ppm : 1000€/heure + investigation
- Récidive < 30 jours : Pénalité doublée
- 3 incidents/trimestre : Audit sécurité obligatoire

5. AMÉLIORATION CONTINUE
- Analyse mensuelle des tendances H2S
- Formation producteurs sur désulfuration
- Veille technologique équipements
- Retour d'expérience inter-sites

Cette procédure est révisée trimestriellement.
Formation obligatoire : Tout personnel technique.
"""
        },
        {
            "code": "PROC-OPER-002", 
            "title": "Gestion des Arrêts de Postes d'Injection Prolongés",
            "category": "Exploitation",
            "content": """PROCÉDURE INTERNE Terranex
Gestion des Arrêts de Postes > 24 heures

RÉFÉRENCE : PROC-OPER-002
VERSION : 4.1
DATE : 20/09/2025
RESPONSABLE : Direction Exploitation

1. CLASSIFICATION DES ARRÊTS PROLONGÉS
1.1 ARRÊT PROGRAMMÉ (MAINTENANCE)
- Planification : 6 mois à l'avance minimum
- Coordination producteurs : Réunion préparatoire
- Solutions alternatives : Postes de délestage
- Communication : CRE + producteurs + collectivités

1.2 ARRÊT TECHNIQUE NON PROGRAMMÉ
- Panne équipement critique
- Défaillance système de sécurité
- Problème infrastructure (canalisation, compression)
- Cyber-incident sur systèmes de contrôle

1.3 ARRÊT RÉGLEMENTAIRE
- Ordre CRE ou autorité compétente
- Non-conformité sécurité grave
- Investigation accident/incident
- Mise aux normes obligatoire

2. PLAN DE CONTINUITÉ RÉSEAU
2.1 ÉVALUATION IMPACT (0-2 heures)
- Capacité totale perdue : Calcul automatique
- Producteurs impactés : Liste et notification
- Solutions de délestage : Postes alternatifs disponibles
- Impact consommateurs finaux : Évaluation risque

2.2 ACTIVATION PLAN B (2-6 heures)
- Réorientation flux : Postes voisins
- Augmentation capacité : Postes non saturés
- Coordination GRT Gaz : Si interconnexion nécessaire
- Communication institutionnelle : Préfecture, CRE

2.3 GESTION LONG TERME (>24 heures)
- Solutions temporaires : Équipements mobiles
- Priorisation injections : Sites critiques d'abord
- Négociation délais : Avec producteurs impactés
- Plan de rattrapage : Post-remise en service

3. OBLIGATIONS RÉGLEMENTAIRES
3.1 DÉCLARATIONS OBLIGATOIRES
- CRE : Notification sous 24h si capacité > 20 MWh/j
- Préfecture : Information si risque sécurité publique
- DREAL : Si impact environnemental potentiel
- Producteurs : Notification contractuelle sous 2h

3.2 REPORTING RENFORCÉ
- Rapport quotidien : Évolution situation
- Point hebdomadaire : CRE et parties prenantes
- Bilan final : Causes, actions, préventions
- Capitalisation : Base de données retour d'expérience

4. INDEMNISATIONS ET RESPONSABILITÉS
4.1 PRODUCTEURS IMPACTÉS
- Indemnisation standard : 80% du CA perdu
- Indemnisation majorée : 100% si faute Terranex
- Plafond annuel : 500 000€ par producteur
- Franchise : 24h (pas d'indemnisation première journée)

4.2 CONSOMMATEURS FINAUX
- Continuité service : Obligation de moyens
- Solutions alternatives : Coordination distributeurs
- Communication : Transparence sur délais
- Compensation : Selon réglementation distribution

5. RETOUR D'EXPÉRIENCE
- Débriefing : Sous 15 jours post-incident
- Plan d'actions : Préventions futures
- Mise à jour procédures : Si nécessaire
- Formation équipes : Leçons apprises

CONTACTS D'URGENCE 24h/24 :
- Astreinte technique : 01.45.XX.XX.XX
- Direction exploitation : 01.45.XX.XX.XX
- CRE (urgence) : 01.44.XX.XX.XX
- Préfecture (sécurité) : 01.40.XX.XX.XX

Révision : Annuelle ou après incident majeur
Prochaine révision : Septembre 2026
"""
        },
        {
            "code": "PROC-SECU-003",
            "title": "Cybersécurité des Systèmes de Contrôle",
            "category": "Sécurité",
            "content": """PROCÉDURE INTERNE Terranex
Cybersécurité des Systèmes de Contrôle-Commande

RÉFÉRENCE : PROC-SECU-003
VERSION : 2.0
DATE : 01/09/2025
RESPONSABLE : RSSI Terranex

1. PÉRIMÈTRE DE SÉCURITÉ
1.1 SYSTÈMES CRITIQUES
- SCADA de supervision réseau
- Systèmes de télémesure (comptage gaz)
- Automates de sécurité (arrêts d'urgence)
- Réseaux de communication industrielle

1.2 CLASSIFICATION SENSIBILITÉ
- TRÈS CRITIQUE : Arrêt d'urgence, sécurité
- CRITIQUE : Supervision, contrôle
- IMPORTANT : Télémesure, reporting
- STANDARD : Administration, bureautique

2. MESURES DE PROTECTION
2.1 ARCHITECTURE RÉSEAU
- Segmentation : Zones étanches par criticité
- Firewall industriels : Filtrage applicatif
- DMZ : Zone démilitarisée pour échanges externes
- Chiffrement : Communications intersites

2.2 AUTHENTIFICATION RENFORCÉE
- Double authentification : Systèmes critiques
- Cartes à puce : Accès sites sensibles
- Biométrie : Salles de contrôle principales
- Gestion des habilitations : Principe du moindre privilège

3. SURVEILLANCE ET DÉTECTION
3.1 MONITORING 24h/24
- SOC (Security Operations Center) : Surveillance continue
- SIEM : Corrélation d'événements sécurité
- Sondes réseau : Détection intrusions
- Analyse comportementale : Détection anomalies

3.2 INDICATEURS D'ALERTE
- Tentatives connexion anormales
- Modifications configuration non autorisées
- Communications vers l'extérieur suspectes
- Comportements utilisateurs atypiques

4. GESTION DES INCIDENTS CYBER
4.1 CLASSIFICATION CYBER-INCIDENTS
- NIVEAU 1 : Tentative bloquée, pas d'impact
- NIVEAU 2 : Intrusion limitée, impact mineur
- NIVEAU 3 : Compromission système, impact majeur
- NIVEAU 4 : Attaque massive, arrêt production

4.2 RÉPONSE GRADUÉE
NIVEAU 1-2 :
- Investigation équipe sécurité
- Renforcement surveillance
- Rapport interne

NIVEAU 3-4 :
- Cellule de crise activée
- Isolation systèmes compromis
- Notification ANSSI sous 24h
- Communication institutionnelle

5. CONTINUITÉ D'ACTIVITÉ
5.1 PLANS DE SECOURS
- Mode dégradé : Fonctionnement manuel
- Sites de repli : Centres de contrôle secondaires
- Sauvegarde données : Temps réel + quotidienne
- Tests réguliers : Trimestriels

5.2 RÉCUPÉRATION POST-INCIDENT
- Analyse forensique : Conservation preuves
- Reconstruction systèmes : Environnement sain
- Tests de non-régression : Validation complète
- Retour exploitation : Validation direction

Cette procédure suit les recommandations ANSSI.
Mise à jour selon évolution menaces cyber.
"""
        },
        {
            "code": "PROC-REG-004",
            "title": "Reporting Réglementaire CRE - Sites Pyrogazéification",
            "category": "Réglementaire",
            "content": """PROCÉDURE INTERNE Terranex
Reporting Réglementaire Spécifique Pyrogazéification

RÉFÉRENCE : PROC-REG-004
VERSION : 1.2
DATE : 10/09/2025
RESPONSABLE : Direction Réglementaire

1. OBLIGATIONS SPÉCIFIQUES PYROGAZÉIFICATION
La pyrogazéification étant une technologie innovante, elle fait l'objet 
d'un reporting renforcé auprès de la CRE selon délibération 2024-001.

2. REPORTING MENSUEL OBLIGATOIRE
2.1 DONNÉES DE PRODUCTION
- Volume total produit (m³ et MWh)
- Répartition par type d'intrants (% massique)
- Consommation énergétique du procédé (MWh)
- Rendement énergétique global (%)
- Taux de disponibilité installation (%)

2.2 ANALYSES QUALITÉ ÉTENDUES
- PCS, Wobbe, H2S, CO2 : Moyennes mensuelles
- Chromatographie complète : C1 à C6+
- Composés organiques volatils (COV) : Liste complète
- Métaux lourds : Hg, Pb, As, Cd, Ni
- Composés soufrés : H2S, mercaptans, sulfures

2.3 DONNÉES ENVIRONNEMENTALES
- Émissions atmosphériques : NOx, SOx, particules
- Rejets aqueux : Caractérisation complète
- Déchets solides : Quantités et filières valorisation
- Nuisances sonores : Mesures périmétriques
- Consommation eau : Volumes et qualité rejets

3. REPORTING TRIMESTRIEL APPROFONDI
3.1 BILAN TECHNIQUE
- Performance énergétique : Évolution rendements
- Incidents techniques : Analyse causes racines
- Maintenance : Préventive et corrective
- Modifications process : Améliorations apportées

3.2 BILAN ÉCONOMIQUE
- Coûts de production : Détail par poste
- Investissements : Réalisés et programmés
- Rentabilité : Indicateurs économiques
- Emplois : Directs et indirects créés

3.3 BILAN ENVIRONNEMENTAL
- Bilan carbone : Émissions évitées vs fossile
- Économie circulaire : Valorisation déchets
- Impact local : Emploi, fiscalité, acceptabilité
- Comparaison technologies : Vs méthanisation classique

4. REPORTING ANNUEL STRATÉGIQUE
4.1 SYNTHÈSE ANNUELLE
- Objectifs vs réalisations
- Évolution réglementaire impactante
- Projets de développement
- Perspectives technologiques

4.2 PROSPECTIVE
- Prévisions production N+1, N+2, N+5
- Investissements programmés
- Évolutions technologiques envisagées
- Analyse des risques futurs

5. MODALITÉS DE TRANSMISSION
5.1 PORTAIL CRE SÉCURISÉ
- Connexion : Certificat électronique
- Format : XML structuré + PDF synthèse
- Délais : 15 du mois suivant (mensuel)
- Validation : Signature électronique

5.2 CONTRÔLES QUALITÉ INTERNE
- Validation technique : Service ingénierie
- Validation réglementaire : Service juridique
- Validation financière : Contrôle de gestion
- Validation finale : Direction générale

6. SANCTIONS EN CAS DE DÉFAILLANCE
- Retard < 5 jours : Rappel formel
- Retard 5-15 jours : Mise en demeure
- Retard > 15 jours : Amende 10 000€
- Données incomplètes : Amende 5 000€
- Données erronées : Amende 15 000€ + audit

7. ARCHIVAGE ET TRAÇABILITÉ
- Conservation : 10 ans minimum
- Support : Numérique sécurisé + papier
- Accès : Personnes habilitées uniquement
- Audit : Traçabilité complète des modifications

Cette procédure est mise à jour selon évolution réglementaire.
Formation annuelle obligatoire équipes concernées.
"""
        },
        {
            "code": "PROC-MAIN-005",
            "title": "Maintenance Préventive Postes Haute Pression",
            "category": "Maintenance", 
            "content": """PROCÉDURE INTERNE Terranex
Maintenance Préventive Postes Haute Pression (67 bar)

RÉFÉRENCE : PROC-MAIN-005
VERSION : 2.3
DATE : 05/09/2025
RESPONSABLE : Direction Maintenance

1. PÉRIMÈTRE D'APPLICATION
Cette procédure s'applique à tous les postes d'injection haute pression 
(67 bar) du réseau Terranex, soit 13 postes répartis sur le territoire.

2. PLANIFICATION MAINTENANCE
2.1 FRÉQUENCES RÉGLEMENTAIRES
- Inspection générale : Annuelle (ESP - Équipement Sous Pression)
- Vérification périodique : Tous les 18 mois
- Requalification : Tous les 5 ans
- Épreuve hydraulique : Tous les 10 ans

2.2 MAINTENANCE PRÉVENTIVE RENFORCÉE
- Contrôle mensuel : Vannes, capteurs, systèmes sécurité
- Contrôle trimestriel : Compression, filtration, régulation
- Contrôle semestriel : Canalisation, supports, isolation
- Contrôle annuel : Structure, fondations, mise à la terre

3. INTERVENTIONS SPÉCIALISÉES
3.1 CONTRÔLES NON DESTRUCTIFS
- Ultrasons : Épaisseur parois, défauts internes
- Magnétoscopie : Fissures surfaces
- Ressuage : Défauts débouchants
- Radiographie : Soudures critiques

3.2 ÉTALONNAGE ÉQUIPEMENTS
- Manomètres : Mensuel (±0,5% précision)
- Débitmètres : Trimestriel (±1% précision)
- Analyseurs gaz : Mensuel (étalons certifiés)
- Systèmes sécurité : Semestriel (test fonctionnel)

4. ARRÊTS PROGRAMMÉS
4.1 PRÉPARATION (J-90 à J-30)
- Coordination producteurs : Réduction injection
- Commande pièces : Stock sécurité + spécifiques
- Planification équipes : Internes + prestataires
- Autorisations : Préfecture si impact sécurité

4.2 EXÉCUTION (J-1 à J+X)
- Consignation : Procédure CONS-001
- Interventions : Selon planning détaillé
- Contrôles : Check-lists obligatoires
- Tests : Validation avant remise en service

4.3 REMISE EN SERVICE (J+X à J+X+3)
- Tests étanchéité : Pression d'épreuve
- Tests fonctionnels : Tous systèmes
- Étalonnage final : Instruments de mesure
- Validation : Commission interne + organisme agréé

5. GESTION DES ANOMALIES
5.1 ANOMALIES MINEURES
- Réparation immédiate : Si possible
- Report intervention : Planification ultérieure
- Surveillance renforcée : Jusqu'à correction
- Documentation : Fiche anomalie ANOM-001

5.2 ANOMALIES MAJEURES
- Arrêt immédiat : Si risque sécurité
- Investigation : Équipe spécialisée
- Réparation d'urgence : Mobilisation exceptionnelle
- Notification : Autorités compétentes

6. DOCUMENTATION OBLIGATOIRE
- Rapport de maintenance : MAIN-RAP-001
- Certificats de conformité : Organismes agréés
- Procès-verbaux d'épreuve : Contrôles réglementaires
- Fiches d'intervention : Détail opérations

7. AMÉLIORATION CONTINUE
- Analyse MTBF : Temps moyen entre pannes
- Optimisation planning : Réduction impact
- Évolution technologique : Veille équipements
- Formation continue : Équipes maintenance

Cette procédure respecte la réglementation ESP (DESP 2014/68/UE).
Révision annuelle obligatoire.
"""
        },
        {
            "code": "PROC-COM-006",
            "title": "Communication de Crise et Gestion Médias",
            "category": "Communication",
            "content": """PROCÉDURE INTERNE Terranex
Communication de Crise et Gestion des Médias

RÉFÉRENCE : PROC-COM-006
VERSION : 1.8
DATE : 25/08/2025
RESPONSABLE : Direction Communication

1. DÉCLENCHEMENT COMMUNICATION DE CRISE
1.1 CRITÈRES DE DÉCLENCHEMENT
- Incident sécurité avec impact externe
- Arrêt réseau > 48h affectant > 100 MW
- Pollution environnementale significative
- Médiatisation négative importante
- Mise en cause responsabilité Terranex

1.2 ACTIVATION CELLULE DE CRISE
- Directeur Général : Chef de cellule
- Directeur Communication : Porte-parole
- Directeur Technique : Expert technique
- Directeur Juridique : Aspects réglementaires
- RSSI : Si incident cyber

2. STRATÉGIE DE COMMUNICATION
2.1 PRINCIPES DIRECTEURS
- Transparence : Information factuelle uniquement
- Rapidité : Première communication sous 2h
- Cohérence : Message unique coordonné
- Responsabilité : Reconnaissance si faute avérée

2.2 PUBLICS CIBLES PRIORITAIRES
- Autorités : CRE, préfecture, DREAL
- Producteurs : Information directe et régulière
- Médias : Conférence de presse si nécessaire
- Riverains : Information via collectivités locales
- Salariés : Communication interne prioritaire

3. OUTILS DE COMMUNICATION
3.1 COMMUNICATION INSTITUTIONNELLE
- Communiqué de presse : Validation DG obligatoire
- Site web Terranex : Bandeau information
- Réseaux sociaux : Messages coordonnés
- Courriers officiels : Autorités et partenaires

3.2 COMMUNICATION TECHNIQUE
- Notes techniques : Experts et journalistes spécialisés
- Webinaires : Producteurs et parties prenantes
- FAQ : Questions récurrentes anticipées
- Dossier de presse : Éléments techniques détaillés

4. GESTION DES MÉDIAS
4.1 RELATIONS PRESSE
- Journalistes spécialisés : Contact privilégié
- Agences de presse : Information simultanée
- Médias locaux : Proximité géographique
- Médias nationaux : Si impact significatif

4.2 INTERVIEWS ET DÉCLARATIONS
- Porte-parole unique : Directeur Communication
- Messages clés : Validation préalable cellule
- Interdictions : Spéculations, accusations
- Formation média : Obligatoire porte-paroles

5. COMMUNICATION INTERNE
5.1 INFORMATION SALARIÉS
- Note interne : Diffusion immédiate
- Réunions équipes : Managers de proximité
- Intranet : Mise à jour continue
- Hotline interne : Questions collaborateurs

5.2 COORDINATION OPÉRATIONNELLE
- Points réguliers : Cellule de crise
- Remontées terrain : Équipes opérationnelles
- Ajustements : Messages selon évolution
- Clôture : Communication fin de crise

6. SUIVI POST-CRISE
6.1 ÉVALUATION COMMUNICATION
- Retombées médias : Analyse quantitative/qualitative
- Perception publique : Sondages si nécessaire
- Leçons apprises : Amélioration procédures
- Formation : Mise à jour selon REX

6.2 CAPITALISATION
- Base de données : Crises précédentes
- Bonnes pratiques : Diffusion interne
- Mise à jour : Procédures et outils
- Veille : Évolution meilleures pratiques

CONTACTS MÉDIAS D'URGENCE :
- AFP : 01.40.XX.XX.XX
- Reuters : 01.42.XX.XX.XX
- Médias énergie : Voir annuaire COM-001

Cette procédure est testée annuellement (exercice de crise).
Formation média obligatoire pour tous les cadres dirigeants.
"""
        }
    ]
    
    # Créer des procédures additionnelles par domaine
    domains = ["Qualité", "Exploitation", "Sécurité", "Maintenance", "Réglementaire", "Commercial", "Technique", "Environnement"]
    additional_procedures = []
    
    for domain in domains:
        for i in range(15):  # 15 procédures par domaine
            proc_num = f"{(domains.index(domain) + 1):02d}{i+1:02d}"
            additional_procedures.append({
                "code": f"PROC-{domain[:3].upper()}-{proc_num}",
                "title": f"Procédure {domain} #{i+1:02d}",
                "category": domain,
                "content": f"""PROCÉDURE INTERNE Terranex
{domain} - Procédure Opérationnelle #{i+1:02d}

RÉFÉRENCE : PROC-{domain[:3].upper()}-{proc_num}
VERSION : {random.randint(1, 5)}.{random.randint(0, 9)}
DATE : {datetime.now().strftime('%d/%m/%Y')}
RESPONSABLE : Direction {domain}

1. OBJET ET CHAMP D'APPLICATION
Cette procédure définit les modalités de gestion {domain.lower()} 
pour les activités de transport de biométhane Terranex.

2. RÉFÉRENCES NORMATIVES
- Code de l'énergie : Articles L.452-1 à L.452-5
- Délibération CRE 2024-001 du 15/01/2024
- Norme NF EN 16723-1 : Spécifications biométhane
- ISO 9001:2015 : Système management qualité
- ISO 14001:2015 : Management environnemental

3. DÉFINITIONS ET ABRÉVIATIONS
- Terranex : Gestionnaire réseau transport gaz
- CRE : Commission de Régulation de l'Énergie
- PCS : Pouvoir Calorifique Supérieur
- H2S : Sulfure d'hydrogène
- COV : Composés Organiques Volatils

4. RESPONSABILITÉS
4.1 DIRECTION {domain.upper()}
- Définition politique {domain.lower()}
- Validation procédures opérationnelles
- Pilotage indicateurs performance
- Reporting direction générale

4.2 ÉQUIPES OPÉRATIONNELLES
- Application procédures terrain
- Remontée anomalies et propositions
- Formation continue obligatoire
- Respect consignes sécurité

5. PROCESSUS OPÉRATIONNEL
5.1 PHASE 1 : PRÉPARATION
- Planification interventions
- Vérification prérequis
- Préparation équipements/outils
- Coordination parties prenantes

5.2 PHASE 2 : EXÉCUTION
- Application check-lists
- Contrôles qualité continus
- Documentation temps réel
- Gestion des aléas

5.3 PHASE 3 : VALIDATION
- Contrôles conformité
- Tests fonctionnels
- Validation hiérarchique
- Clôture administrative

6. INDICATEURS DE PERFORMANCE
- Taux de conformité : > 98%
- Délai moyen intervention : < 4h
- Satisfaction clients : > 95%
- Coût unitaire : Optimisation continue

7. AMÉLIORATION CONTINUE
- Revue mensuelle indicateurs
- Analyse écarts et non-conformités
- Plan d'actions correctives
- Mise à jour procédure si nécessaire

8. FORMATION ET SENSIBILISATION
- Formation initiale : 2 jours
- Recyclage annuel : 1 jour
- Évaluation compétences : Annuelle
- Habilitations spécifiques : Selon poste

Cette procédure fait partie du système qualité Terranex.
Révision annuelle obligatoire.
Prochaine révision : {domain} {datetime.now().year + 1}

Document contrôlé - Diffusion restreinte
© Terranex {datetime.now().year} - Tous droits réservés
"""
            })
    
    all_procedures = procedures + additional_procedures
    created_files = []
    
    print(f"📖 Génération de {len(all_procedures)} procédures internes...")
    
    for proc in all_procedures:
        filepath = procedures_dir / f"{proc['code']}_{proc['title'].replace(' ', '_').replace('#', 'N').replace('/', '_')}.txt"
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(proc['content'])
        created_files.append(filepath)
    
    return created_files

def create_massive_regulations():
    """Crée de nombreux textes réglementaires CRE"""
    
    regulations_dir = Path("unstructured_docs/terranex_legal/reglementation_cre")
    regulations_dir.mkdir(parents=True, exist_ok=True)
    
    # Délibérations CRE par année
    base_regulations = []
    
    for year in range(2020, 2026):
        # 8-12 délibérations par an
        for delib_num in range(1, random.randint(8, 13)):
            delib_id = f"{year}-{delib_num:03d}"
            
            topics = [
                "Tarifs injection biométhane",
                "Spécifications qualité gaz", 
                "Procédures raccordement",
                "Sanctions et pénalités",
                "Reporting producteurs",
                "Sécurité installations",
                "Protection environnement",
                "Innovation technologique",
                "Équilibrage réseau",
                "Comptage et mesure",
                "Maintenance infrastructure",
                "Cybersécurité"
            ]
            
            topic = topics[delib_num % len(topics)]
            
            base_regulations.append({
                "id": delib_id,
                "title": f"Délibération CRE {delib_id} - {topic}",
                "topic": topic,
                "year": year,
                "content": f"""COMMISSION DE RÉGULATION DE L'ÉNERGIE
Délibération du {random.randint(1, 28)}/{random.randint(1, 12)}/{year}

DÉLIBÉRATION N° {delib_id}
Portant sur {topic.lower()} dans les réseaux de transport

La Commission de régulation de l'énergie (CRE),

VU le code de l'énergie, notamment ses articles L. 134-1 et suivants ;
VU la directive 2009/73/CE du Parlement européen et du Conseil du 13 juillet 2009 ;
VU la délibération de la CRE du {random.randint(1, 28)}/{random.randint(1, 12)}/{year-1} ;
VU la consultation publique du {random.randint(1, 28)}/{random.randint(1, 12)}/{year} ;

CONSIDÉRANT que le développement du biométhane contribue aux objectifs 
de transition énergétique de la France ;

CONSIDÉRANT la nécessité d'adapter la réglementation aux évolutions 
technologiques et aux enjeux de sécurité ;

CONSIDÉRANT les observations des gestionnaires de réseaux et des producteurs ;

DÉCIDE :

ARTICLE 1 - DISPOSITIONS GÉNÉRALES
1.1 CHAMP D'APPLICATION
La présente délibération s'applique à tous les sites d'injection de biométhane 
raccordés aux réseaux de transport, quelle que soit leur technologie de production.

1.2 DÉFINITIONS
- Biométhane : Gaz produit à partir de biomasse par méthanisation ou gazéification
- Point d'injection : Interface entre installation producteur et réseau transport
- Gestionnaire de réseau : Terranex pour le réseau de transport
- Producteur : Exploitant d'une installation de production de biométhane

ARTICLE 2 - {topic.upper()}
{f'''2.1 TARIFS D'INJECTION
- Tarif de base : {2.30 + (year-2020)*0.05:.2f} €/MWh injecté
- Majoration qualité premium : +0,30 €/MWh
- Majoration innovation technologique : +0,50 €/MWh
- Minoration non-conformité : -1,00 €/MWh

2.2 ÉVOLUTION TARIFAIRE
Les tarifs sont révisés annuellement en fonction :
- De l'évolution des coûts de réseau
- Des objectifs de développement du biométhane
- De la qualité moyenne du gaz injecté
- Des investissements nécessaires''' if 'Tarifs' in topic else f'''2.1 SPÉCIFICATIONS TECHNIQUES
Pour {topic.lower()}, les exigences suivantes s'appliquent :
- Conformité aux normes européennes EN 16723-1
- Respect des seuils définis en annexe technique
- Contrôles selon fréquences réglementaires
- Documentation complète obligatoire

2.2 MODALITÉS DE CONTRÔLE
- Contrôles périodiques par organismes agréés
- Audits inopinés de la CRE
- Auto-contrôles producteurs
- Supervision continue gestionnaires réseau'''}

ARTICLE 3 - OBLIGATIONS DES PRODUCTEURS
3.1 OBLIGATIONS TECHNIQUES
- Respect des spécifications de qualité
- Maintenance préventive selon planning
- Formation personnel aux procédures
- Mise à jour équipements selon évolution normative

3.2 OBLIGATIONS ADMINISTRATIVES
- Déclaration mensuelle de production
- Transmission analyses qualité
- Rapport annuel d'activité
- Notification incidents sous 24h

ARTICLE 4 - OBLIGATIONS DES GESTIONNAIRES DE RÉSEAU
4.1 OBLIGATIONS OPÉRATIONNELLES
- Maintien capacité d'injection contractuelle
- Supervision qualité gaz transporté
- Coordination équilibrage réseau
- Gestion des situations d'urgence

4.2 OBLIGATIONS DE REPORTING
- Bilan mensuel injection par site
- Rapport annuel développement biométhane
- Notification incidents à la CRE
- Statistiques qualité trimestrielles

ARTICLE 5 - SANCTIONS ET CONTRÔLES
5.1 SANCTIONS ADMINISTRATIVES
En cas de manquement aux obligations :
- Mise en demeure : 30 jours pour régularisation
- Amende administrative : 0,5% à 3% du chiffre d'affaires
- Suspension temporaire : 1 à 6 mois
- Retrait d'autorisation : En cas de faute grave

5.2 PROCÉDURE CONTRADICTOIRE
- Notification griefs : Courrier recommandé
- Délai de réponse : 30 jours calendaires
- Audition : Devant commission spécialisée
- Décision motivée : Sous 60 jours

ARTICLE 6 - RECOURS ET CONTENTIEUX
6.1 RECOURS ADMINISTRATIF
- Recours gracieux : Auprès de la CRE (2 mois)
- Recours hiérarchique : Ministre (2 mois)
- Médiation : Médiateur national de l'énergie

6.2 RECOURS CONTENTIEUX
- Juridiction compétente : Cour d'appel de Paris
- Délai : 2 mois à compter de la notification
- Représentation : Avocat obligatoire
- Procédure : Référé possible si urgence

ARTICLE 7 - DISPOSITIONS TRANSITOIRES
7.1 ENTRÉE EN VIGUEUR
La présente délibération entre en vigueur le 1er janvier {year+1}.

7.2 DISPOSITIONS ABROGÉES
Sont abrogées les dispositions contraires de la délibération {year-1}-{random.randint(1, 150):03d}.

7.3 MESURES TRANSITOIRES
Les contrats en cours s'adaptent aux nouvelles dispositions dans un délai de 6 mois.

ARTICLE 8 - PUBLICATION ET NOTIFICATION
La présente délibération est publiée au Journal officiel de la République française.
Elle est notifiée aux gestionnaires de réseaux et aux producteurs concernés.

Fait à Paris, le {random.randint(1, 28)}/{random.randint(1, 12)}/{year}

Le Président de la Commission de régulation de l'énergie
Jean CASTEX

Les membres de la Commission :
- Mme Catherine EDWIGE, Vice-présidente
- M. Ivan FAUCHEUX, Commissaire  
- Mme Laure REINHART, Commissaire
- M. Jean-Laurent LASTELLE, Commissaire

ANNEXES :
- Annexe 1 : Spécifications techniques détaillées
- Annexe 2 : Modèles de reporting
- Annexe 3 : Grilles tarifaires
- Annexe 4 : Procédures de contrôle

RÉFÉRENCES :
- Code de l'énergie : L.134-1 à L.134-35
- Directive 2009/73/CE (marché intérieur du gaz)
- Règlement UE 2017/460 (codes réseau transport)
- Norme EN 16723-1 (spécifications biométhane)
"""
            })
    
    # Ajouter des arrêtés ministériels
    ministerial_orders = [
        "Arrêté qualité gaz naturel", "Arrêté sécurité installations", 
        "Arrêté protection environnement", "Arrêté formation personnel",
        "Arrêté contrôles périodiques", "Arrêté équipements sous pression"
    ]
    
    for year in range(2020, 2026):
        for order in ministerial_orders:
            base_regulations.append({
                "id": f"ARRETE-{year}-{ministerial_orders.index(order)+1:02d}",
                "title": f"Arrêté du {random.randint(1, 28)}/{random.randint(1, 12)}/{year} - {order}",
                "topic": order,
                "year": year,
                "content": f"""MINISTÈRE DE LA TRANSITION ÉNERGÉTIQUE
Arrêté du {random.randint(1, 28)}/{random.randint(1, 12)}/{year}

ARRÊTÉ RELATIF À {order.upper()}
dans les installations de production et d'injection de biométhane

Le ministre de la transition énergétique,

VU le code de l'énergie ;
VU le code de l'environnement ;
VU l'avis de la Commission de régulation de l'énergie ;
VU la consultation du public du {random.randint(1, 28)}/{random.randint(1, 12)}/{year-1} ;

ARRÊTE :

Article 1er - Champ d'application
Le présent arrêté s'applique aux installations de production de biométhane 
raccordées aux réseaux de transport de gaz naturel.

Article 2 - Prescriptions techniques
Les installations doivent respecter les prescriptions suivantes :
- Conformité aux normes en vigueur
- Contrôles périodiques obligatoires
- Maintenance préventive programmée
- Formation du personnel d'exploitation

Article 3 - Contrôles et vérifications
- Contrôles initiaux : Avant mise en service
- Contrôles périodiques : Selon planning réglementaire
- Contrôles inopinés : Par services compétents
- Auto-contrôles : Selon procédures internes

Article 4 - Sanctions
Le non-respect des prescriptions expose à :
- Mise en demeure de se conformer
- Consignation de l'installation
- Amende administrative
- Poursuites pénales si nécessaire

Article 5 - Dispositions transitoires
Les installations existantes disposent de 12 mois pour se mettre en conformité.

Article 6 - Exécution
Le directeur général de l'énergie et du climat est chargé de l'exécution 
du présent arrêté, qui sera publié au Journal officiel.

Fait le {random.randint(1, 28)}/{random.randint(1, 12)}/{year}

Le ministre de la transition énergétique
[Signature]

ANNEXES TECHNIQUES :
- Spécifications détaillées par technologie
- Procédures de contrôle
- Modèles de déclaration
- Liste organismes agréés
"""
            })
    
    created_files = []
    
    print(f"⚖️ Génération de {len(base_regulations)} textes réglementaires...")
    
    for reg in base_regulations:
        filename = f"{reg['id']}_{reg['topic'].replace(' ', '_').replace('/', '_')}.txt"
        filepath = regulations_dir / filename
        
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(reg['content'])
        
        created_files.append(filepath)
    
    return created_files

def create_technical_documents():
    """Crée des documents techniques spécialisés"""
    
    # Créer un dossier technique
    tech_dir = Path("unstructured_docs/terranex_legal/documents_techniques")
    tech_dir.mkdir(parents=True, exist_ok=True)
    
    technical_docs = []
    
    # Guides techniques par technologie
    technologies = ["Méthanisation_Liquide", "Méthanisation_Sèche", "Pyrogazéification", "Gazéification_Plasma"]
    
    for tech in technologies:
        for doc_type in ["Guide_Raccordement", "Spécifications_Qualité", "Procédures_Maintenance", "Manuel_Sécurité"]:
            technical_docs.append({
                "name": f"TECH_{tech}_{doc_type}",
                "title": f"Document Technique - {tech.replace('_', ' ')} - {doc_type.replace('_', ' ')}",
                "content": f"""DOCUMENT TECHNIQUE Terranex
{doc_type.replace('_', ' ')} - {tech.replace('_', ' ')}

RÉFÉRENCE : TECH-{tech[:3]}-{doc_type[:3]}-001
VERSION : 2.{random.randint(0, 9)}
DATE : {datetime.now().strftime('%d/%m/%Y')}
CLASSIFICATION : Usage interne Terranex

1. INTRODUCTION
Ce document technique détaille les spécifications pour la technologie 
{tech.replace('_', ' ').lower()} dans le contexte du réseau Terranex.

2. SPÉCIFICATIONS TECHNIQUES
{f'''La {tech.replace('_', ' ').lower()} présente les caractéristiques suivantes :
- Rendement énergétique : {random.randint(75, 85)}%
- Température de fonctionnement : {random.randint(35, 55)}°C
- Pression de service : {random.randint(1, 3)} bar
- Temps de séjour : {random.randint(15, 30)} jours''' if 'Méthanisation' in tech else f'''La {tech.replace('_', ' ').lower()} fonctionne selon les paramètres :
- Température de gazéification : {random.randint(800, 1200)}°C
- Pression de service : {random.randint(10, 25)} bar
- Temps de séjour : {random.randint(30, 120)} minutes
- Rendement gazéification : {random.randint(80, 90)}%'''}

3. EXIGENCES QUALITÉ SPÉCIFIQUES
- PCS attendu : {10.5 + random.random()*0.8:.2f} kWh/m³
- Variabilité maximale : ±{random.randint(3, 8)}%
- Impuretés spécifiques : Selon technologie
- Stabilité production : {random.randint(90, 98)}% du temps

4. PROCÉDURES DE CONTRÔLE
- Analyses en ligne : Paramètres critiques
- Prélèvements : Selon norme ISO 10715
- Laboratoire : Accréditation COFRAC obligatoire
- Fréquence : Adaptée à la technologie

5. MAINTENANCE SPÉCIALISÉE
- Personnel qualifié : Formation constructeur obligatoire
- Pièces détachées : Stock sécurité 6 mois
- Interventions préventives : Planning optimisé
- Documentation : Traçabilité complète

Ce document est mis à jour selon évolution technologique.
Diffusion : Personnel technique habilité uniquement.
"""
            })
    
    created_files = []
    
    print(f"🔧 Génération de {len(technical_docs)} documents techniques...")
    
    for doc in technical_docs:
        filepath = tech_dir / f"{doc['name']}.txt"
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(doc['content'])
        created_files.append(filepath)
    
    return created_files

def main():
    """Génère MASSIVEMENT tous les documents"""
    
    print("🏛️ GÉNÉRATION MASSIVE DE DOCUMENTS JURIDIQUES TERRANEX")
    print("=" * 80)
    print("🎯 Objectif : Créer des centaines de documents pour analyses avancées")
    print("")
    
    all_files = []
    
    # 1. Contrats (massif)
    print("📋 GÉNÉRATION MASSIVE DES CONTRATS...")
    contracts = create_massive_contracts()
    all_files.extend(contracts)
    print(f"✅ {len(contracts)} contrats créés")
    
    # 2. Procédures internes (massif)
    print("\n📖 GÉNÉRATION MASSIVE DES PROCÉDURES...")
    procedures = create_massive_procedures()
    all_files.extend(procedures)
    print(f"✅ {len(procedures)} procédures créées")
    
    # 3. Réglementation CRE (massif)
    print("\n⚖️ GÉNÉRATION MASSIVE DE LA RÉGLEMENTATION...")
    regulations = create_massive_regulations()
    all_files.extend(regulations)
    print(f"✅ {len(regulations)} textes réglementaires créés")
    
    # 4. Documents techniques
    print("\n🔧 GÉNÉRATION DES DOCUMENTS TECHNIQUES...")
    technical = create_technical_documents()
    all_files.extend(technical)
    print(f"✅ {len(technical)} documents techniques créés")
    
    # Statistiques finales
    total_size = sum(f.stat().st_size for f in all_files) / (1024*1024)  # MB
    
    print(f"\n🎉 GÉNÉRATION MASSIVE TERMINÉE !")
    print("=" * 50)
    print(f"📊 STATISTIQUES FINALES :")
    print(f"   - Total documents : {len(all_files)}")
    print(f"   - Contrats : {len(contracts)}")
    print(f"   - Procédures : {len(procedures)}")
    print(f"   - Réglementation : {len(regulations)}")
    print(f"   - Documents techniques : {len(technical)}")
    print(f"   - Taille totale : {total_size:.2f} MB")
    print(f"   - Répertoire : ./unstructured_docs/terranex_legal/")
    
    print(f"\n🎯 EXEMPLES DE QUESTIONS SUPPORTÉES :")
    print("   • 'Pénalités H2S > 5 ppm ?' → Contrats + Procédures + CRE")
    print("   • 'Procédure arrêt poste 24h ?' → Procédures internes détaillées")
    print("   • 'Obligations pyrogazéification ?' → Réglementation + Techniques")
    print("   • 'Tarifs injection 2024 ?' → Délibérations CRE")
    print("   • 'Formation personnel requis ?' → Procédures + Arrêtés")
    
    print(f"\n📁 STRUCTURE CRÉÉE :")
    print("   unstructured_docs/terranex_legal/")
    print("   ├── contrats/ (contrats producteurs)")
    print("   ├── procedures_internes/ (procédures Terranex)")
    print("   ├── reglementation_cre/ (délibérations, arrêtés)")
    print("   └── documents_techniques/ (guides spécialisés)")
    
    return all_files

if __name__ == "__main__":
    main()
