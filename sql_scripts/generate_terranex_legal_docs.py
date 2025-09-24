#!/usr/bin/env python3
"""
Générateur de documents juridiques et réglementaires Terranex
Crée des contrats, procédures et textes réglementaires réalistes
"""

import os
from pathlib import Path
from datetime import datetime, timedelta
import random

def create_contract_documents():
    """Crée des contrats de raccordement et d'injection"""
    
    contracts_dir = Path("natran_documents/contrats")
    contracts_dir.mkdir(parents=True, exist_ok=True)
    
    # Producteurs basés sur notre modèle de données
    producers = [
        {"name": "Méthavert Nord", "region": "Hauts-de-France", "site": "Biométhane Artois", "capacity": 24.5},
        {"name": "BioGaz Solutions", "region": "Hauts-de-France", "site": "Energie Verte Cambrai", "capacity": 18.2},
        {"name": "Agri-Energie Picardie", "region": "Hauts-de-France", "site": "Méthacentre Picardie", "capacity": 32.8},
        {"name": "Champagne Méthanisation", "region": "Grand Est", "site": "BioGaz Champagne", "capacity": 15.6},
        {"name": "Lorraine BioEnergie", "region": "Grand Est", "site": "Energie Lorraine Bio", "capacity": 22.1},
        {"name": "Normandie Méthanisation", "region": "Normandie", "site": "Normandie BioGaz", "capacity": 35.2},
        {"name": "Bretagne BioEnergie", "region": "Bretagne", "site": "Armor Biométhane", "capacity": 26.3},
        {"name": "Loire Valley BioGas", "region": "Pays de la Loire", "site": "Loire Méthanisation", "capacity": 17.8},
        {"name": "Occitanie BioGas", "region": "Occitanie", "site": "Toulouse Méthan", "capacity": 41.2},
        {"name": "Rhône-Alpes Energies", "region": "Auvergne-Rhône-Alpes", "site": "Rhône BioGaz", "capacity": 33.1},
    ]
    
    contract_templates = [
        "contrat_raccordement", "contrat_injection", "avenant_capacite", 
        "accord_qualite", "convention_maintenance", "contrat_transport"
    ]
    
    created_files = []
    
    for i, producer in enumerate(producers):
        for j, template in enumerate(contract_templates):
            contract_id = f"CTR-{2020 + (i % 5)}-{(i*10 + j):03d}"
            filename = f"{template}_{producer['name'].replace(' ', '_')}_{contract_id}.txt"
            filepath = contracts_dir / filename
            
            # Contenu du contrat
            content = f"""CONTRAT DE {template.upper().replace('_', ' ')}
Terranex - Gestionnaire du Réseau de Transport de Gaz

CONTRAT N° : {contract_id}
DATE DE SIGNATURE : {datetime(2020 + (i % 5), random.randint(1, 12), random.randint(1, 28)).strftime('%d/%m/%Y')}
DURÉE : 15 ans renouvelable

PARTIES :
- Terranex (ex-GRT Gaz), gestionnaire du réseau de transport
- {producer['name']}, producteur de biométhane

SITE CONCERNÉ :
- Nom : {producer['site']}
- Localisation : {producer['region']}
- Capacité nominale : {producer['capacity']} MWh/jour
- Point d'injection : Poste Terranex associé

ARTICLE 1 - OBJET DU CONTRAT
Le présent contrat définit les conditions de raccordement et d'injection 
de biométhane produit par {producer['name']} sur le réseau de transport 
géré par Terranex.

ARTICLE 2 - OBLIGATIONS DE QUALITÉ
Le producteur s'engage à respecter les spécifications suivantes :
- PCS minimum : 10.5 kWh/m³
- Indice de Wobbe : entre 12.8 et 13.5
- Teneur en H2S : maximum 5 ppm
- Teneur en CO2 : maximum 3%
- Conformité aux normes NF EN 16723-1

ARTICLE 3 - PÉNALITÉS QUALITÉ
En cas de non-conformité qualité :
- H2S > 5 ppm : Arrêt immédiat + pénalité 500€/heure d'arrêt
- CO2 > 3% : Dérogation possible, pénalité 50€/MWh injecté
- PCS < 10.5 kWh/m³ : Pénalité 20€/MWh + obligation de correction
- Non-conformité répétée (>3 fois/mois) : Suspension temporaire

ARTICLE 4 - CAPACITÉ ET DÉBIT
- Capacité contractuelle : {producer['capacity']} MWh/jour
- Débit maximal autorisé : {int(producer['capacity'] * 24 * 10.8)} m³/h
- Modulation autorisée : ±20% de la capacité nominale
- Préavis pour dépassement : 48h minimum

ARTICLE 5 - OBLIGATIONS DE MAINTENANCE
Le producteur doit :
- Maintenance préventive trimestrielle
- Arrêt programmé : préavis 15 jours
- Disponibilité minimale : 95% annuelle
- Analyses qualité : minimum 1 par semaine

ARTICLE 6 - PROCÉDURES D'URGENCE
En cas d'incident :
- Notification Terranex : immédiate (24h/24)
- Arrêt d'urgence : sous 30 minutes
- Rapport d'incident : sous 48h
- Investigation conjointe si nécessaire

ARTICLE 7 - FACTURATION ET PAIEMENT
- Tarif d'injection : selon délibération CRE en vigueur
- Facturation mensuelle
- Paiement à 30 jours
- Pénalités de retard : 3% mensuel

ARTICLE 8 - RÉSILIATION
Causes de résiliation :
- Non-respect qualité répété (>5 incidents/an)
- Défaut de paiement > 60 jours
- Non-conformité sécurité grave
- Modification réglementaire incompatible

ARTICLE 9 - LITIGES
- Médiation préalable obligatoire
- Juridiction compétente : Tribunal de Paris
- Droit applicable : Droit français
- Référence CRE : Délibération 2023-XX

SIGNATURES :
Terranex : ________________
{producer['name']} : ________________

Date : {datetime.now().strftime('%d/%m/%Y')}
Lieu : Paris

ANNEXES :
- Spécifications techniques détaillées
- Procédures opérationnelles
- Grille tarifaire
- Plan du point d'injection
"""
            
            with open(filepath, 'w', encoding='utf-8') as f:
                f.write(content)
            
            created_files.append(filepath)
    
    return created_files

def create_internal_procedures():
    """Crée des procédures internes Terranex"""
    
    procedures_dir = Path("natran_documents/procedures_internes")
    procedures_dir.mkdir(parents=True, exist_ok=True)
    
    procedures = [
        {
            "name": "PROC_QUALITE_NON_CONFORME",
            "title": "Procédure de Gestion des Non-Conformités Qualité",
            "content": """PROCÉDURE INTERNE Terranex
Gestion des Non-Conformités Qualité du Biométhane

RÉFÉRENCE : PROC-QUAL-001
VERSION : 3.2
DATE : 15/09/2025
RESPONSABLE : Direction Technique Terranex

1. OBJET ET DOMAINE D'APPLICATION
Cette procédure définit les actions à entreprendre en cas de détection 
d'une non-conformité qualité du biométhane injecté sur le réseau.

2. SEUILS DE NON-CONFORMITÉ
- H2S > 5 ppm : Non-conformité critique
- CO2 > 3% : Non-conformité majeure  
- PCS < 10.5 kWh/m³ : Non-conformité mineure
- Indice Wobbe hors plage [12.8-13.5] : Non-conformité technique

3. ACTIONS IMMÉDIATES (H2S > 5 ppm)
3.1 Arrêt automatique de l'injection (< 30 min)
3.2 Notification du producteur (immédiate)
3.3 Alerte équipe technique Terranex (SMS + email)
3.4 Isolation du tronçon si nécessaire
3.5 Analyse de confirmation (double contrôle)

4. PROCÉDURE DE REMISE EN SERVICE
4.1 Correction par le producteur
4.2 Nouvelle analyse qualité conforme
4.3 Test d'injection supervisé (débit réduit)
4.4 Validation équipe technique Terranex
4.5 Remise en service normale

5. PÉNALITÉS CONTRACTUELLES
- H2S critique : 500€/heure d'arrêt
- CO2 majeur : 50€/MWh injecté non-conforme
- PCS mineur : 20€/MWh + obligation correction
- Récidive (>3/mois) : Suspension 30 jours

6. REPORTING ET TRAÇABILITÉ
6.1 Fiche d'incident (formulaire FORM-INC-001)
6.2 Rapport mensuel de conformité
6.3 Transmission CRE si incident grave
6.4 Archivage 10 ans minimum

7. RESPONSABILITÉS
- Technicien qualité : Détection et première analyse
- Chef d'exploitation : Décision d'arrêt
- Direction technique : Validation remise en service
- Service juridique : Application pénalités

MISE À JOUR : Cette procédure est révisée annuellement
PROCHAINE RÉVISION : Septembre 2026
"""
        },
        {
            "name": "PROC_ARRET_POSTE_INJECTION",
            "title": "Procédure d'Arrêt de Poste d'Injection",
            "content": """PROCÉDURE INTERNE Terranex
Gestion des Arrêts de Postes d'Injection

RÉFÉRENCE : PROC-OPER-002
VERSION : 2.1
DATE : 10/09/2025
RESPONSABLE : Direction Exploitation

1. CLASSIFICATION DES ARRÊTS
1.1 Arrêt programmé (maintenance préventive)
1.2 Arrêt d'urgence (sécurité, qualité)
1.3 Arrêt technique (panne équipement)
1.4 Arrêt réglementaire (ordre CRE)

2. ARRÊT POSTE > 24 HEURES
2.1 NOTIFICATION IMMÉDIATE
- Producteurs impactés : notification sous 2h
- CRE : déclaration sous 24h si capacité > 20 MWh/j
- Préfecture : information si risque sécurité
- Centre national : alerte réseau

2.2 PLAN DE CONTINUITÉ
- Évaluation capacités postes voisins
- Réorientation flux si possible
- Coordination avec GRT Gaz si interconnexion
- Communication publique si impact significatif

2.3 ACTIONS TECHNIQUES
- Diagnostic cause racine (sous 6h)
- Plan de réparation avec délais (sous 12h)
- Mobilisation équipes spécialisées
- Pièces de rechange en urgence

3. PROCÉDURE DE REMISE EN SERVICE
3.1 Tests de fonctionnement complets
3.2 Validation sécurité (check-list SECU-001)
3.3 Test d'injection à débit réduit
3.4 Montée en charge progressive (paliers 25%, 50%, 75%, 100%)
3.5 Validation finale et déclaration CRE

4. INDEMNISATIONS
- Producteur : selon contrat, généralement 80% CA perdu
- Force majeure : pas d'indemnisation
- Faute Terranex : indemnisation intégrale + dommages
- Arrêt réglementaire : compensation selon décision CRE

5. DOCUMENTATION OBLIGATOIRE
- Rapport d'arrêt (FORM-ARR-001)
- Analyse des causes (FORM-ANA-001)  
- Plan d'actions correctives
- Validation remise en service
- Bilan financier des impacts

CONTACTS D'URGENCE 24h/24 :
- Astreinte technique : 01.XX.XX.XX.XX
- Direction exploitation : 01.XX.XX.XX.XX
- Service juridique : 01.XX.XX.XX.XX
"""
        },
        {
            "name": "PROC_NOUVEAU_SITE_PYROGAZEIFICATION",
            "title": "Procédure de Raccordement Nouveau Site Pyrogazéification",
            "content": """PROCÉDURE INTERNE Terranex
Raccordement Nouveau Site de Pyrogazéification

RÉFÉRENCE : PROC-RAC-003
VERSION : 1.0
DATE : 01/09/2025
RESPONSABLE : Direction Développement

1. SPÉCIFICITÉS PYROGAZÉIFICATION
La pyrogazéification produit un gaz de composition différente de la 
méthanisation classique, nécessitant des contrôles renforcés.

2. OBLIGATIONS RÉGLEMENTAIRES RENFORCÉES
2.1 DOSSIER TECHNIQUE COMPLET
- Étude d'impact environnemental
- Analyse des risques HAZOP
- Certification équipements (ATEX, PED)
- Validation procédé par organisme agréé

2.2 ANALYSES QUALITÉ SPÉCIFIQUES
- Chromatographie complète (C1-C6+)
- Recherche composés organiques volatils (COV)
- Métaux lourds (plomb, mercure)
- Composés soufrés étendus
- Fréquence : quotidienne les 6 premiers mois

2.3 REPORTING RÉGLEMENTAIRE MENSUEL
- Bilan de production détaillé
- Analyses qualité complètes
- Incidents et non-conformités
- Consommation énergétique du procédé
- Émissions atmosphériques

3. ÉTAPES DE VALIDATION
3.1 PHASE 1 - INSTRUCTION DOSSIER (6 mois)
- Réception dossier technique complet
- Instruction par équipes spécialisées
- Consultation organismes externes
- Avis préfecture et DREAL

3.2 PHASE 2 - TESTS ET VALIDATION (3 mois)
- Tests d'injection à débit réduit
- Validation qualité sur 30 jours
- Tests de sécurité complets
- Formation équipes exploitation

3.3 PHASE 3 - MISE EN SERVICE COMMERCIALE
- Autorisation finale Terranex
- Déclaration CRE
- Contrat commercial signé
- Intégration systèmes de supervision

4. SURVEILLANCE RENFORCÉE (12 premiers mois)
- Analyses qualité quotidiennes
- Inspections mensuelles
- Audits trimestriels
- Reporting mensuel obligatoire à la CRE

5. CRITÈRES DE VALIDATION FINALE
- 30 jours consécutifs sans non-conformité
- Disponibilité > 95%
- Validation organisme de contrôle
- Accord écrit direction technique Terranex

Cette procédure s'applique à tous les nouveaux sites de pyrogazéification.
Mise à jour annuelle obligatoire selon évolution réglementaire.
"""
        },
        {
            "name": "PROC_GESTION_INCIDENTS_SECURITE",
            "title": "Procédure de Gestion des Incidents de Sécurité",
            "content": """PROCÉDURE INTERNE Terranex
Gestion des Incidents de Sécurité

RÉFÉRENCE : PROC-SECU-001
VERSION : 4.0
DATE : 20/08/2025
RESPONSABLE : Direction Sécurité

1. CLASSIFICATION DES INCIDENTS
1.1 NIVEAU 1 - CRITIQUE
- Fuite de gaz avec risque d'explosion
- Blessure grave ou décès
- Pollution environnementale majeure
- Cyber-attaque sur systèmes critiques

1.2 NIVEAU 2 - MAJEUR  
- Fuite mineure sans risque immédiat
- Dysfonctionnement équipement sécurité
- Non-conformité réglementaire grave
- Tentative d'intrusion physique

1.3 NIVEAU 3 - MINEUR
- Anomalie détectée par surveillance
- Non-conformité procédure
- Incident sans conséquence
- Défaillance équipement non critique

2. ACTIONS IMMÉDIATES NIVEAU 1
2.1 SÉCURISATION (0-15 minutes)
- Arrêt d'urgence installations
- Évacuation zone dangereuse
- Alerte services secours (18/112)
- Mise en sécurité personnel

2.2 NOTIFICATION (15-30 minutes)
- Direction générale Terranex
- Préfecture et DREAL
- CRE si impact réseau
- Assurances et service juridique

2.3 GESTION DE CRISE (1-24 heures)
- Cellule de crise activée
- Communication médias
- Coordination autorités
- Expertise technique externe

3. OBLIGATIONS RÉGLEMENTAIRES
3.1 DÉCLARATIONS OBLIGATOIRES
- ARIA (Analyse Recherche Information Accidents) : sous 72h
- CRE : notification immédiate si impact réseau
- DREAL : selon gravité environnementale
- Inspection du travail : si accident personnel

3.2 ENQUÊTE ET RAPPORT
- Investigation interne : sous 15 jours
- Rapport final : sous 30 jours
- Plan d'actions correctives
- Suivi mise en œuvre

4. RESPONSABILITÉS
- Chef d'exploitation : Première intervention
- Direction sécurité : Coordination générale
- Service juridique : Aspects réglementaires
- Communication : Relations externes

Cette procédure est mise à jour selon retour d'expérience.
Formation annuelle obligatoire pour tout le personnel.
"""
        }
    ]
    
    created_files = []
    
    # Créer les procédures
    for proc in procedures:
        filepath = procedures_dir / f"{proc['name']}.txt"
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(proc['content'])
        created_files.append(filepath)
    
    return created_files

def create_cre_regulations():
    """Crée des textes réglementaires CRE"""
    
    regulations_dir = Path("natran_documents/reglementation_cre")
    regulations_dir.mkdir(parents=True, exist_ok=True)
    
    regulations = [
        {
            "name": "DELIBERATION_CRE_2024_001_Biomethane",
            "title": "Délibération CRE - Tarifs d'injection biométhane 2024",
            "content": """COMMISSION DE RÉGULATION DE L'ÉNERGIE
Délibération du 15 janvier 2024

DÉLIBÉRATION N° 2024-001
Portant sur les tarifs d'injection de biométhane dans les réseaux de transport

La Commission de régulation de l'énergie (CRE),

VU le code de l'énergie, notamment ses articles L. 134-1 et suivants ;
VU la directive 2009/73/CE du 13 juillet 2009 ;
VU la délibération de la CRE du 12 décembre 2023 ;

CONSIDÉRANT que le développement du biométhane contribue aux objectifs 
de transition énergétique ;

CONSIDÉRANT la nécessité d'adapter les tarifs aux évolutions technologiques ;

DÉCIDE :

ARTICLE 1 - TARIFS D'INJECTION 2024
Les tarifs d'injection de biométhane dans le réseau de transport sont fixés comme suit :
- Tarif de base : 2,50 €/MWh injecté
- Majoration haute qualité (PCS > 11 kWh/m³) : +0,30 €/MWh
- Majoration technologie innovante (pyrogazéification) : +0,50 €/MWh
- Minoration non-conformité qualité : -1,00 €/MWh

ARTICLE 2 - PÉNALITÉS QUALITÉ
En application de l'article L.452-2 du code de l'énergie :
- H2S > 5 ppm : Pénalité 500 €/heure d'arrêt réseau
- CO2 > 3% : Pénalité 50 €/MWh non-conforme
- Non-conformité répétée : Suspension injection 30 jours

ARTICLE 3 - OBLIGATIONS DE REPORTING
Les gestionnaires de réseau doivent transmettre mensuellement :
- Volumes injectés par site et par mois
- Analyses qualité complètes
- Incidents et non-conformités
- Évolution des capacités installées

ARTICLE 4 - CONTRÔLES ET SANCTIONS
La CRE peut diligenter des contrôles inopinés.
Sanctions possibles :
- Amende administrative : jusqu'à 3% du CA
- Suspension d'autorisation : 6 mois maximum
- Mise en demeure publique

ARTICLE 5 - ENTRÉE EN VIGUEUR
La présente délibération entre en vigueur le 1er février 2024.
Elle abroge la délibération 2023-XX du 15 décembre 2023.

Fait à Paris, le 15 janvier 2024
Le Président de la CRE
Jean CASTEX
"""
        },
        {
            "name": "DELIBERATION_CRE_2023_156_Qualite_Biomethane",
            "title": "Spécifications qualité biométhane",
            "content": """COMMISSION DE RÉGULATION DE L'ÉNERGIE
Délibération du 12 décembre 2023

DÉLIBÉRATION N° 2023-156
Spécifications de qualité pour l'injection de biométhane

ARTICLE 1 - SPÉCIFICATIONS OBLIGATOIRES
Le biométhane injecté doit respecter les caractéristiques suivantes :

1.1 POUVOIR CALORIFIQUE SUPÉRIEUR (PCS)
- Valeur minimale : 10,5 kWh/m³ (0°C, 1013,25 mbar)
- Valeur maximale : 11,5 kWh/m³
- Tolérance : ±2% sur la valeur déclarée

1.2 INDICE DE WOBBE
- Plage autorisée : 12,8 à 13,5 MJ/m³
- Méthode de calcul : selon norme ISO 6976
- Contrôle : minimum hebdomadaire

1.3 COMPOSANTS INDÉSIRABLES
- H2S (sulfure d'hydrogène) : ≤ 5 mg/m³ (≈ 3,5 ppm)
- CO2 (dioxyde de carbone) : ≤ 3% molaire
- O2 (oxygène) : ≤ 0,01% molaire
- Eau : point de rosée ≤ -5°C à 70 bar

1.4 COMPOSANTS TRACES
- Composés organiques halogénés : ≤ 10 mg/m³
- Métaux (Hg, Pb, As) : selon directive 2000/76/CE
- Particules : ≤ 1 mg/m³

ARTICLE 2 - MÉTHODES D'ANALYSE
2.1 CHROMATOGRAPHIE EN PHASE GAZEUSE
- Détecteur : FID, TCD ou spectrométrie de masse
- Étalonnage : selon norme ISO 6974
- Incertitude : ≤ 2% relative

2.2 FRÉQUENCE DES CONTRÔLES
- Sites < 20 MWh/j : hebdomadaire
- Sites ≥ 20 MWh/j : quotidienne
- Nouveaux sites : quotidienne (6 premiers mois)
- Contrôles inopinés CRE : trimestriels

ARTICLE 3 - NON-CONFORMITÉS
3.1 GESTION DES DÉPASSEMENTS
- Dépassement mineur (< 10%) : dérogation 48h possible
- Dépassement majeur (> 10%) : arrêt immédiat
- Non-conformité répétée : suspension 30 jours

3.2 PROCÉDURE DE REMISE EN CONFORMITÉ
- Correction par le producteur
- Nouvelle analyse conforme
- Validation par organisme agréé
- Autorisation de reprise par gestionnaire réseau

Cette délibération s'applique à tous les sites d'injection de biométhane.
Révision prévue en décembre 2025.
"""
        },
        {
            "name": "CODE_ENERGIE_ARTICLE_L452",
            "title": "Code de l'Énergie - Article L.452-2",
            "content": """CODE DE L'ÉNERGIE
Article L.452-2 - Obligations des producteurs de biométhane

Modifié par LOI n°2023-175 du 10 mars 2023

Les producteurs de biométhane qui injectent leur production dans un réseau 
de transport ou de distribution de gaz naturel sont soumis aux obligations suivantes :

1° Respecter les spécifications de qualité définies par la Commission de 
régulation de l'énergie, notamment en matière de :
- Pouvoir calorifique supérieur
- Indice de Wobbe  
- Teneur en composants indésirables
- Caractéristiques physico-chimiques

2° Mettre en place un système de surveillance continue de la qualité du gaz injecté ;

3° Transmettre au gestionnaire de réseau et à la Commission de régulation 
de l'énergie les données relatives à :
- La production mensuelle
- Les analyses de qualité
- Les incidents de fonctionnement
- Les arrêts programmés et non programmés

4° Souscrire une assurance responsabilité civile couvrant les dommages 
susceptibles d'être causés aux tiers du fait de l'injection ;

5° Respecter les consignes d'exploitation du gestionnaire de réseau ;

6° Participer aux coûts de développement et de renforcement du réseau 
selon les modalités définies par la Commission de régulation de l'énergie.

SANCTIONS :
Le non-respect de ces obligations peut entraîner :
- Une amende administrative dont le montant ne peut excéder 3 % du 
  chiffre d'affaires hors taxes du dernier exercice clos
- La suspension temporaire de l'autorisation d'injection
- L'obligation de mise en conformité sous astreinte

CONTRÔLES :
La Commission de régulation de l'énergie peut procéder à des contrôles 
sur pièces et sur place. Les agents assermentés ont accès aux installations 
et à tous documents nécessaires à l'accomplissement de leur mission.

RECOURS :
Les décisions de la Commission peuvent faire l'objet d'un recours devant 
la cour d'appel de Paris dans un délai de deux mois.
"""
        }
    ]
    
    created_files = []
    
    # Créer les textes réglementaires
    for reg in regulations:
        filepath = regulations_dir / f"{reg['name']}.txt"
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(reg['content'])
        created_files.append(filepath)
    
    return created_files

def main():
    """Génère tous les documents juridiques Terranex"""
    
    print("🏛️ Génération des documents juridiques et réglementaires Terranex")
    print("=" * 60)
    
    all_files = []
    
    # 1. Contrats
    print("\n📋 Génération des contrats...")
    contracts = create_contract_documents()
    all_files.extend(contracts)
    print(f"✅ {len(contracts)} contrats créés")
    
    # 2. Procédures internes
    print("\n📖 Génération des procédures internes...")
    procedures = create_internal_procedures()
    all_files.extend(procedures)
    print(f"✅ {len(procedures)} procédures créées")
    
    # 3. Réglementation CRE
    print("\n⚖️ Génération des textes réglementaires...")
    regulations = create_cre_regulations()
    all_files.extend(regulations)
    print(f"✅ {len(regulations)} textes réglementaires créés")
    
    # Statistiques finales
    total_size = sum(f.stat().st_size for f in all_files) / 1024  # KB
    print(f"\n📊 RÉSUMÉ FINAL:")
    print(f"   - Total documents : {len(all_files)}")
    print(f"   - Contrats : {len(contracts)}")
    print(f"   - Procédures : {len(procedures)}")
    print(f"   - Réglementation : {len(regulations)}")
    print(f"   - Taille totale : {total_size:.1f} KB")
    print(f"   - Répertoire : ./natran_documents/")
    
    print(f"\n🎯 EXEMPLES DE QUESTIONS SUPPORTÉES:")
    print("   • Pénalités H2S > 5 ppm ? → Contrats + Procédures")
    print("   • Procédure arrêt poste 24h ? → Procédures internes")  
    print("   • Obligations pyrogazéification ? → Réglementation CRE")
    
    return all_files

if __name__ == "__main__":
    main()
