-- ========================================================================
-- CRÉATION TABLE TERRANEX_PARSED_CONTENT
-- Table simulée avec des documents Terranex pour Cortex Search
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- Créer la table parsed_content pour Terranex
CREATE OR REPLACE TABLE TERRANEX_PARSED_CONTENT (
    relative_path VARCHAR(500),
    file_url VARCHAR(1000),
    filename VARCHAR(200),
    document_type VARCHAR(50),
    titre_document VARCHAR(200),
    content TEXT,
    parsed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

-- Insérer des documents simulés pour la démo Terranex
INSERT INTO TERRANEX_PARSED_CONTENT VALUES
-- CONTRATS
('contrats/CTR_Terranex_Normandie_CTR-2024-001.txt', 
 'https://terranex-docs/contrats/CTR_Terranex_Normandie_CTR-2024-001.txt',
 'CTR_Terranex_Normandie_CTR-2024-001.txt',
 'CONTRAT',
 'Contrat Terranex Normandie 2024-001',
 'CONTRAT DE PRODUCTION DE BIOMÉTHANE - SITE NORMANDIE

TERRANEX NORMANDIE SAS
Contrat n°CTR-2024-001
Site de production: Caen (14)

ARTICLE 1 - OBJET DU CONTRAT
Le présent contrat porte sur la production de biométhane par méthanisation liquide des déchets organiques municipaux. La capacité nominale du site est de 120,5 MWh/jour.

ARTICLE 2 - OBLIGATIONS TECHNIQUES
- Production conforme aux spécifications GrDF
- Indice de Wobbe: 13,4-13,6 kWh/m³
- Teneur H2S < 10 ppm
- Injection au poste MP 40 bars de Caen

ARTICLE 3 - DURÉE ET RENOUVELLEMENT
Contrat valable du 01/01/2024 au 31/12/2029
Renouvellement automatique sauf préavis de 6 mois

ARTICLE 4 - CONDITIONS FINANCIÈRES
Tarif d\'achat: 95,00 €/MWh
Prime à l\'injection: 2,5 €/MWh
Bonus qualité: 1,0 €/MWh si conformité > 98%',
 CURRENT_TIMESTAMP()),

('contrats/CTR_Terranex_Bretagne_CTR-2024-002.txt',
 'https://terranex-docs/contrats/CTR_Terranex_Bretagne_CTR-2024-002.txt',
 'CTR_Terranex_Bretagne_CTR-2024-002.txt',
 'CONTRAT',
 'Contrat Terranex Bretagne 2024-002',
 'CONTRAT DE PRODUCTION DE BIOMÉTHANE - SITE BRETAGNE

TERRANEX BRETAGNE SARL
Contrat n°CTR-2024-002
Site de production: Rennes (35)

ARTICLE 1 - OBJET DU CONTRAT
Production de biométhane par méthanisation sèche des résidus agricoles. Capacité nominale: 95,8 MWh/jour.

ARTICLE 2 - SPÉCIFICATIONS TECHNIQUES
- Technologie: Méthanisation sèche discontinue
- PCS minimum: 10,8 kWh/m³
- Injection réseau MP Rennes
- Contrôles qualité: Laboratoire Terranex Central

ARTICLE 3 - OBLIGATIONS ENVIRONNEMENTALES
- Traitement des digestats selon réglementation ICPE
- Réduction des émissions de 85% vs combustibles fossiles
- Rapport annuel d\'impact environnemental

ARTICLE 4 - PÉNALITÉS ET BONUS
Malus non-conformité: -5 €/MWh
Bonus disponibilité > 95%: +2 €/MWh',
 CURRENT_TIMESTAMP()),

-- PROCEDURES
('procedures/PROC_Maintenance_Digesteurs_v2.1.txt',
 'https://terranex-docs/procedures/PROC_Maintenance_Digesteurs_v2.1.txt',
 'PROC_Maintenance_Digesteurs_v2.1.txt',
 'PROCEDURE',
 'Procédure Maintenance Digesteurs v2.1',
 'PROCÉDURE TERRANEX - MAINTENANCE PRÉVENTIVE DES DIGESTEURS
Version 2.1 - Applicable tous sites

SECTION 1 - FRÉQUENCE DES INTERVENTIONS
- Inspection quotidienne: Température, pression, pH
- Maintenance hebdomadaire: Vérification agitateurs
- Maintenance mensuelle: Analyse complète digestats
- Maintenance trimestrielle: Révision système injection

SECTION 2 - PARAMÈTRES DE CONTRÔLE
Température optimale: 38-42°C
pH digesteur: 7,0-8,2
Pression de service: 0,5-2,0 bars
Taux de matière sèche: 8-12%

SECTION 3 - ACTIONS CORRECTIVES
Si température < 35°C: Vérifier système chauffage
Si pH < 6,8: Ajouter solution tampon
Si pression > 2,5 bars: Purger et vérifier soupapes

SECTION 4 - TRAÇABILITÉ
Toutes les interventions doivent être consignées dans le registre GMAO avec signature du technicien responsable.',
 CURRENT_TIMESTAMP());

-- Statistiques de vérification
SELECT 'Table TERRANEX_PARSED_CONTENT créée avec succès!' AS status;
SELECT 
    document_type,
    COUNT(*) as nombre_documents
FROM TERRANEX_PARSED_CONTENT 
GROUP BY document_type
ORDER BY document_type;
