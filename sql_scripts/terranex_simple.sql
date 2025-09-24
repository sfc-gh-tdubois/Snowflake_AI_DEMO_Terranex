-- Terranex Biométhane - Table SITE_DIM
USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

CREATE OR REPLACE TABLE SITE_DIM (
    id_site INT PRIMARY KEY,
    nom_site VARCHAR(200) NOT NULL,
    id_producteur INT NOT NULL,
    nom_producteur VARCHAR(200) NOT NULL,
    technologie_production VARCHAR(100) NOT NULL,
    type_intrants VARCHAR(200),
    capacite_nominale_mwh_jour DECIMAL(10,2),
    date_mise_en_service DATE,
    coordonnees_gps VARCHAR(50),
    region VARCHAR(100),
    departement VARCHAR(100),
    code_postal VARCHAR(10),
    statut_operationnel VARCHAR(50) DEFAULT 'ACTIF',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO SITE_DIM (
    id_site, nom_site, id_producteur, nom_producteur, 
    technologie_production, type_intrants, capacite_nominale_mwh_jour,
    date_mise_en_service, coordonnees_gps, region, departement, code_postal, statut_operationnel
) VALUES
(1, 'Biométhane Artois', 101, 'Méthavert Nord', 'Méthanisation voie liquide', 'Déchets agricoles, CIVE, fumiers bovins', 24.5, '2019-03-15', '50.2910,2.7775', 'Hauts-de-France', 'Pas-de-Calais', '62000', 'ACTIF'),
(2, 'Energie Verte Cambrai', 102, 'BioGaz Solutions', 'Méthanisation voie sèche', 'Résidus de cultures, déchets verts', 18.2, '2020-06-10', '50.1759,3.2347', 'Hauts-de-France', 'Nord', '59400', 'ACTIF'),
(3, 'Méthacentre Picardie', 103, 'Agri-Energie Picardie', 'Méthanisation infiniment mélangé', 'Betteraves, maïs ensilage, lisier porc', 32.8, '2018-11-22', '49.8942,2.2957', 'Hauts-de-France', 'Somme', '80000', 'ACTIF'),
(4, 'BioGaz Champagne', 104, 'Champagne Méthanisation', 'Méthanisation voie liquide', 'Marc de raisin, résidus viticoles', 15.6, '2021-02-28', '49.2628,4.0347', 'Grand Est', 'Marne', '51100', 'ACTIF'),
(5, 'Energie Lorraine Bio', 105, 'Lorraine BioEnergie', 'Méthanisation voie sèche', 'Déchets forestiers, sciures, copeaux', 22.1, '2019-09-14', '48.6921,6.1844', 'Grand Est', 'Vosges', '88000', 'ACTIF'),
(6, 'Méthan Alsace', 106, 'Alsace Renewable', 'Pyrogazéification', 'Déchets verts urbains, biodéchets', 28.4, '2020-12-05', '48.5734,7.7521', 'Grand Est', 'Bas-Rhin', '67000', 'MAINTENANCE'),
(7, 'Normandie BioGaz', 107, 'Normandie Méthanisation', 'Méthanisation voie liquide', 'Déchets laitiers, fumiers bovins', 35.2, '2017-05-18', '49.1829,-0.3707', 'Normandie', 'Calvados', '14000', 'ACTIF'),
(8, 'Energie Bocage', 108, 'Bocage Energies', 'Méthanisation infiniment mélangé', 'Herbes, fauches, résidus elagage', 19.7, '2019-01-12', '48.8383,-1.0927', 'Normandie', 'Orne', '61000', 'ACTIF'),
(9, 'Armor Biométhane', 109, 'Bretagne BioEnergie', 'Méthanisation voie liquide', 'Lisier porc, algues marines', 26.3, '2018-08-30', '48.7817,-3.4596', 'Bretagne', 'Cotes-Armor', '22000', 'ACTIF'),
(10, 'Finistère Vert', 110, 'Finistère Energies', 'Méthanisation voie sèche', 'Déchets de poissonnerie, algues', 21.9, '2020-04-17', '48.1020,-4.1024', 'Bretagne', 'Finistère', '29000', 'ACTIF'),
(11, 'Loire Méthanisation', 111, 'Loire Valley BioGas', 'Méthanisation voie liquide', 'Résidus viticoles, marc de raisin', 17.8, '2019-07-25', '47.2184,-1.5536', 'Pays de la Loire', 'Loire-Atlantique', '44000', 'ACTIF'),
(12, 'Vendée BioEnergie', 112, 'Vendée Renewable', 'Méthanisation infiniment mélangé', 'Déchets agricoles, fumiers', 30.5, '2018-03-08', '46.6706,-1.4267', 'Pays de la Loire', 'Vendée', '85000', 'ACTIF'),
(13, 'Aquitaine Méthan', 113, 'Nouvelle-Aquitaine BioGas', 'Méthanisation voie liquide', 'Résidus viticoles, déchets agricoles', 23.7, '2020-10-12', '44.8378,-0.5792', 'Nouvelle-Aquitaine', 'Gironde', '33000', 'ACTIF'),
(14, 'Charente BioEnergie', 114, 'Charente Méthanisation', 'Méthanisation voie sèche', 'Résidus de distillerie, marc', 16.4, '2019-12-20', '45.6480,0.1562', 'Nouvelle-Aquitaine', 'Charente', '16000', 'ACTIF'),
(15, 'Toulouse Méthan', 115, 'Occitanie BioGas', 'Pyrogazéification', 'Déchets urbains, biodéchets', 41.2, '2018-06-14', '43.6047,1.4442', 'Occitanie', 'Haute-Garonne', '31000', 'ACTIF'),
(16, 'Languedoc BioEnergie', 116, 'Languedoc Méthanisation', 'Méthanisation voie liquide', 'Résidus viticoles, marc de raisin', 20.3, '2020-01-30', '43.6119,3.8772', 'Occitanie', 'Hérault', '34000', 'ACTIF'),
(17, 'Rhône BioGaz', 117, 'Rhône-Alpes Energies', 'Méthanisation infiniment mélangé', 'Déchets laitiers, fumiers bovins', 33.1, '2017-11-03', '45.7640,4.8357', 'Auvergne-Rhône-Alpes', 'Rhône', '69000', 'ACTIF'),
(18, 'Savoie Méthan', 118, 'Savoie BioEnergie', 'Méthanisation voie sèche', 'Résidus forestiers, sciures', 25.6, '2019-05-22', '45.5646,5.9178', 'Auvergne-Rhône-Alpes', 'Savoie', '73000', 'ACTIF'),
(19, 'Provence BioGaz', 119, 'PACA Méthanisation', 'Méthanisation voie liquide', 'Déchets oléicoles, résidus agricoles', 18.9, '2020-08-15', '43.9352,4.8066', 'Provence-Alpes-Cote Azur', 'Vaucluse', '84000', 'ACTIF'),
(20, 'Cote Azur Méthan', 120, 'Azur BioEnergie', 'Pyrogazéification', 'Déchets verts urbains, élagage', 22.7, '2018-12-10', '43.7102,7.2620', 'Provence-Alpes-Cote Azur', 'Alpes-Maritimes', '06000', 'ACTIF'),
(21, 'Innovation Lab Metz', 121, 'Terranex R&D', 'Méthanisation haute température', 'Déchets mixtes, biodéchets urbains', 12.5, '2021-09-01', '49.1193,6.1757', 'Grand Est', 'Moselle', '57000', 'ACTIF'),
(22, 'Démonstrateur Lyon', 122, 'Terranex Innovation', 'Gazéification plasma', 'Déchets ultimes, CSR', 8.3, '2022-03-15', '45.7578,4.8320', 'Auvergne-Rhône-Alpes', 'Rhône', '69100', 'ACTIF'),
(23, 'Maintenance Bordeaux', 113, 'Nouvelle-Aquitaine BioGas', 'Méthanisation voie liquide', 'Résidus viticoles, déchets agricoles', 27.4, '2017-04-20', '44.8404,-0.5805', 'Nouvelle-Aquitaine', 'Gironde', '33200', 'MAINTENANCE'),
(24, 'Arrêt Technique Nord', 102, 'BioGaz Solutions', 'Méthanisation voie sèche', 'Résidus de cultures, déchets verts', 19.8, '2018-10-05', '50.6292,3.0573', 'Hauts-de-France', 'Nord', '59300', 'ARRETE');

-- Statistiques
SELECT 'Total sites' as metric, COUNT(*) as value FROM SITE_DIM
UNION ALL
SELECT 'Sites actifs', COUNT(*) FROM SITE_DIM WHERE statut_operationnel = 'ACTIF'
UNION ALL
SELECT 'Capacité totale MWh/jour', ROUND(SUM(capacite_nominale_mwh_jour), 1) FROM SITE_DIM WHERE statut_operationnel = 'ACTIF'
UNION ALL
SELECT 'Nombre producteurs', COUNT(DISTINCT id_producteur) FROM SITE_DIM
UNION ALL
SELECT 'Nombre régions', COUNT(DISTINCT region) FROM SITE_DIM;

SELECT 'Table SITE_DIM créée avec succès!' as status;
