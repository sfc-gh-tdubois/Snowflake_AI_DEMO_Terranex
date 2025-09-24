INSERT INTO SF_AI_DEMO.DEMO_SCHEMA.SITE_DIM (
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
(10, 'Finistère Vert', 110, 'Finistère Energies', 'Méthanisation voie sèche', 'Déchets de poissonnerie, algues', 21.9, '2020-04-17', '48.1020,-4.1024', 'Bretagne', 'Finistère', '29000', 'ACTIF');
