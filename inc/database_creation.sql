-- Création de la base de données
CREATE DATABASE IF NOT EXISTS loiFinance CHARACTER SET utf8mb4 COLLATE
utf8mb4_general_ci;
USE loiFinance;
-- Table 1 : Prévisions macroéconomiques
CREATE TABLE previsions_macroeconomiques (
id INT AUTO_INCREMENT PRIMARY KEY,
annee INT NOT NULL,
pib_nominal DECIMAL(15,2),
taux_croissance DECIMAL(5,2),
indice_prix_consommation DECIMAL(5,2),
ratio_depenses_publiques DECIMAL(5,2),
solde_global DECIMAL(10,2),
solde_primaire DECIMAL(10,2),
taux_change_dollar DECIMAL(10,2),
taux_change_euro DECIMAL(10,2),
investissement_public DECIMAL(5,2),
investissement_prive DECIMAL(5,2),
taux_pression_fiscale DECIMAL(5,2)
);
-- Table 2 : Croissance sectorielle
CREATE TABLE croissance_sectorielle (
id INT AUTO_INCREMENT PRIMARY KEY,
secteur VARCHAR(100) NOT NULL,
croissance_2024 DECIMAL(5,2),
croissance_2025 DECIMAL(5,2)
);
-- Table 3 : Recettes fiscales intérieures
CREATE TABLE recettes_fiscales_interieures (
id INT AUTO_INCREMENT PRIMARY KEY,
nature_impot VARCHAR(200) NOT NULL,
montant_2024 DECIMAL(15,2),
montant_2025 DECIMAL(15,2)
);
-- Table 4 : Recettes douanieres
CREATE TABLE recettes_douanieres (
id INT AUTO_INCREMENT PRIMARY KEY,
type_droit_ou_taxe VARCHAR(200) NOT NULL,
montant_2024 DECIMAL(15,2),
montant_2025 DECIMAL(15,2)
);-- Table 5 : Recettes non fiscales
CREATE TABLE recettes_non_fiscales (
id INT AUTO_INCREMENT PRIMARY KEY,
categorie VARCHAR(200) NOT NULL,
montant_2024 DECIMAL(15,2),
montant_2025 DECIMAL(15,2)
);
-- Table 6 : Dons
CREATE TABLE dons (
id INT AUTO_INCREMENT PRIMARY KEY,
type_don VARCHAR(200) NOT NULL,
montant_2024 DECIMAL(15,2),
montant_2025 DECIMAL(15,2)
);
-- Table 7 : Dépenses par rubrique
CREATE TABLE depenses_rubriques (
id INT AUTO_INCREMENT PRIMARY KEY,
rubrique VARCHAR(200) NOT NULL,
montant_2024 DECIMAL(15,2),
montant_2025 DECIMAL(15,2)
);
-- Table 8 : Dépenses de soldes
CREATE TABLE depenses_soldes (
id INT AUTO_INCREMENT PRIMARY KEY,
libelle VARCHAR(200) NOT NULL,
montant_2024 DECIMAL(15,2),
montant_2025 DECIMAL(15,2),
ecart DECIMAL(15,2)
);
-- Table 9 : Dépenses de fonctionnement
CREATE TABLE depenses_fonctionnement (
id INT AUTO_INCREMENT PRIMARY KEY,
categorie VARCHAR(200) NOT NULL,
montant_2024 DECIMAL(15,2),
montant_2025 DECIMAL(15,2),
ecart DECIMAL(15,2)
);
-- Table 10 : Répartition du budget par ministère
CREATE TABLE budget_ministeres (
id INT AUTO_INCREMENT PRIMARY KEY,
institution VARCHAR(255) NOT NULL,
montant_2024 DECIMAL(15,2),
montant_2025 DECIMAL(15,2)
);-- Table 11 : Déficit budgétaire
CREATE TABLE deficit_budgetaire (
id INT AUTO_INCREMENT PRIMARY KEY,
recettes_totales DECIMAL(15,2),
depenses_totales DECIMAL(15,2),
deficit DECIMAL(15,2),
annee INT
);
-- Table 12 : Financement du déficit
CREATE TABLE financement_deficit (
id INT AUTO_INCREMENT PRIMARY KEY,
source_financement VARCHAR(200),
montant DECIMAL(15,2)
);
-- Table 13 : Dispositions fiscales
CREATE TABLE dispositions_fiscales (
id INT AUTO_INCREMENT PRIMARY KEY,
categorie VARCHAR(200),
description TEXT
);
-- Table 14 : Dispositions douanières
CREATE TABLE dispositions_douanieres (
id INT AUTO_INCREMENT PRIMARY KEY,
description TEXT
);
-- Table 15 : Acronymes
CREATE TABLE acronymes (
id INT AUTO_INCREMENT PRIMARY KEY,
acronyme VARCHAR(50),
definition TEXT
);
-- Table 16 : Glossaire
CREATE TABLE glossaire (
id INT AUTO_INCREMENT PRIMARY KEY,
terme VARCHAR(100),
definition TEXT
);


CREATE TABLE TabRecetteNames(
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100)
);
INSERT INTO TabRecetteNames(titre)
VALUES ('recettes_fiscales_interieures'),
 ('recettes_douanieres'),
 ('recettes_non_fiscales'),
 ('dons');




INSERT INTO previsions_macroeconomiques
(annee, pib_nominal, taux_croissance, indice_prix_consommation, ratio_depenses_publiques,
solde_global, solde_primaire, taux_change_dollar, taux_change_euro, investissement_public,
investissement_prive, taux_pression_fiscale)
VALUES(2024, 78945.40, 4.4, 8.2, 16.2, -4.3, 214.2, 4508.6, 4905.5, 6.1, 14.6, 10.6),
(2025, 88851.60, 5.0, 7.1, 18.4, -4.1, 1097.6, 4688.8, 5275.2, 9.6, 12.0, 11.2),
(2026, 99826.30, 5.2, 7.2, 17.8, -4.1, 866.0, 4853.2, 5532.7, 8.3, 13.7, 11.8);


INSERT INTO croissance_sectorielle (secteur, croissance_2024, croissance_2025) VALUES
('Secteur primaire', 5.3, 7.8),
('Agriculture', 6.0, 9.5),
('Élevage et pêche', 3.9, 4.0),
('Sylviculture', 1.0, 1.1),
('Secteur secondaire', -3.3, 3.4),
('Industrie extractive', -20.8, 4.0),
('Agroalimentaire', 0.9, 2.4),
('Textile', 31.6, 4.0),
('Bois, papier, imprimerie', 0.4, 0.7),
('Matériaux de construction', 7.9, 8.0),
('Industrie métallique', 7.2, 7.3),
('Machines et équipements électriques', 3.1, 3.2),
('Industries diverses', 0.5, 0.6),
('Électricité, eau, gaz', 3.9, 4.0),
('Secteur tertiaire', 5.0, 5.4),
('Bâtiments et travaux publics', 3.2, 3.6),
('Commerce', 4.2, 4.3),
('Hôtellerie et restauration', 14.7, 14.9),
('Transport', 7.0, 7.2),
('Poste et télécommunication', 13.4, 13.7),
('Banque et assurance', 5.3, 6.1),
('Services aux entreprises', 2.3, 2.4),
('Administration publique', 1.7, 1.9),
('Éducation', 1.7, 1.8),
('Santé', 1.8, 1.9),
('Services aux ménages', 1.3, 1.4);


INSERT INTO recettes_fiscales_interieures (nature_impot, montant_2024, montant_2025) VALUES
('Impôt sur les revenus', 1179.0, 1411.4),
('Impôt sur les revenus salariaux et assimilés', 848.2, 889.9),
('Impôt sur les revenus des capitaux mobiliers', 78.2, 93.7),
('Impôt sur les plus-values immobilières', 14.0, 18.3),
('Impôt synthétique', 132.3, 164.7),
('Droit d’enregistrement', 49.0, 62.8),
('TVA intérieure', 1400.2, 1742.2),
('Impôt sur les marchés publics', 148.7, 250.0),
('Droit d’accises', 754.1, 955.4),
('Taxes sur les assurances', 17.2, 20.6),
('Droit de timbres', 14.1, 16.8),
('Autres taxes intérieures', 1.5, 2.7);


INSERT INTO recettes_douanieres (type_droit_ou_taxe,
montant_2024, montant_2025) VALUES
('Droit de douane', 847.5, 1010.7),
('TVA à l’importation', 1768.3, 2148.3),
('Taxe sur les produits pétroliers', 308.0, 326.0),
('TVA produits pétroliers', 842.8, 879.0),
('Droit de navigation', 1.2, 1.9),
('Autres taxes douanières', 0.2, 0.1);


INSERT INTO recettes_non_fiscales (categorie,
montant_2024, montant_2025) VALUES
('Dividendes', 89.5, 120.2),
('Produits immobiliers', 0.5, 2.1),
('Redevance de pêche', 10.0, 15.0),
('Redevance minière', 84.9, 331.2),
('Autres redevances', 9.7, 10.0),
('Produits des activités publiques', 11.1, 8.1),
('Autres ressources non fiscales', 140.1, 5.2);

INSERT INTO dons (type_don, montant_2024,
montant_2025) VALUES
('Dons courants', 0.3, 31.0),
('Dons en capital', 1086.0, 2445.6);


INSERT INTO depenses_rubriques (rubrique,
montant_2024, montant_2025) VALUES('Dépenses de personnel', 5667.4, 6420.3),
('Biens et services', 2267.3, 2630.2),
('Transferts et subventions', 5232.4, 6298.5),
('Intérêts de la dette', 691.7, 727.3),
('Investissements', 9248.7, 13315.4),
('Prêts nets', 0.0, 0.0);


INSERT INTO depenses_soldes (libelle, montant_2024, montant_2025,
ecart) VALUES
('Solde primaire', -214.2, -1097.6, -883.4),
('Solde global', -4.3, -4.1, 0.2);


INSERT INTO depenses_fonctionnement (categorie,
montant_2024, montant_2025, ecart) VALUES
('Rémunérations', 5667.4, 6420.3, 752.9),
('Transferts et subventions', 5232.4, 6298.5, 1066.1),
('Fonctionnement hors salaires', 2267.3, 2630.2, 362.9),
('Intérêts de la dette', 691.7, 727.3, 35.6);

INSERT INTO budget_ministeres (institution,
montant_2024, montant_2025) VALUES
('Présidence de la République', 879.5, 1002.4),
('Primature', 68.2, 75.0),
('Assemblé Nationale', 69.5, 75.4),
('Sénat', 44.0, 52.4),
('Haut Conseil pour la Défense de la Démocratie', 15.8, 18.4),
('Cour Suprême', 21.9, 27.3),
('Conseil d’État', 6.4, 7.7),
('Cour des Comptes', 14.3, 18.7),
('CENI', 24.3, 30.5),
('Ministère de la Défense Nationale', 1385.1, 1508.3),
('Ministère de la Justice', 303.2, 354.6),
('Ministère des Affaires Étrangères', 156.5, 168.5),
('Ministère de l’Intérieur et Décentralisation', 1213.0, 1238.2),
('Ministère de l’Économie et des Finances', 1825.5, 1932.7),
('Ministère de l’Éducation Nationale', 3062.8, 3587.3),
('Ministère de la Santé Publique', 2015.2, 2440.6),
('Ministère de l’Enseignement Supérieur et Recherche Scientifique', 943.3, 1093.8),
('Ministère de l’Agriculture et de l’Élevage', 1520.4, 1777.8),
('Ministère de l’Eau, Assainissement et Hygiène', 1306.4, 1656.2),
('Ministère des Travaux Publics', 2574.4, 3257.8),
('Ministère des Mines', 156.9, 216.5),
('Ministère de la Pêche et de l’Économie Bleue', 267.3, 380.2),
('Ministère du Tourisme', 205.4, 237.0),
('Ministère de l’Environnement et Dév Durable', 365.7, 427.2),
('Ministère de la Jeunesse et Sports', 194.3, 240.7),
('Ministère de la Sécurité Publique', 822.0, 929.4),
('Ministère de la Communication et Culture', 135.7, 179.3);


INSERT INTO dispositions_fiscales (categorie, description) VALUES
('TVA', 'Exonération de TVA sur les matériels agricoles et intrants pour soutenir la production
locale.'),
('Impôt sur les revenus', 'Révision du barème IRSA pour favoriser les bas revenus.'),
('Secteur minier', 'Renforcement de la fiscalité minière avec révision des redevances.'),
('Petites entreprises', 'Extension du régime de l’impôt synthétique aux petites entreprisesformelles.'),
('Numérisation fiscale', 'Généralisation de la facturation électronique et sécurisation des
recettes.'),
('Transports', 'Révision des taxes applicables aux véhicules importés selon la cylindrée.'),
('Produits pétroliers', 'Révision de la structure de taxation sur les produits pétroliers.'),
('Lutte contre la fraude', 'Renforcement des contrôles fiscaux et douaniers pour améliorer les
recettes publiques.'),
('Zones franches', 'Révision progressive des avantages fiscaux dans les zones franches
industrielles.'),
('Banques et assurances', 'Introduction de mesures fiscales sur certaines operations financieres.');



INSERT INTO dispositions_douanieres (description) VALUES
('Révision du tarif des droits de douane sur certains produits importés pour protéger l’industrie
locale.'),
('Exonération temporaire des droits de douane sur les équipements destinés aux énergies
renouvelables.'),
('Renforcement de la lutte contre la fraude douanière par le contrôle digitalisé des
marchandises.'),
('Application stricte de la valeur transactionnelle selon les normes internationales de l’OMD.'),
('Modernisation des procédures d’import/export via la douane électronique.'),
('Révision des régimes douaniers économiques pour favoriser les investissements.'),
('Fiscalité renforcée sur les produits de luxe importés.'),
('Réduction des exonérations abusives au niveau des franchises douanières.');

INSERT INTO acronymes (acronyme, definition) VALUES
('PIB', 'Produit Intérieur Brut'),
('IRSA', 'Impôt sur les Revenus Salariaux et Assimilés'),
('TVA', 'Taxe sur la Valeur Ajoutée'),
('OMD', 'Organisation Mondiale des Douanes'),
('FMI', 'Fonds Monétaire International'),
('BAD', 'Banque Africaine de Développement'),
('BM', 'Banque Mondiale'),
('UE', 'Union Européenne'),
('TOFE', 'Tableau des Opérations Financières de l’État'),
('IST', 'Impôt Synthétique'),
('DGI', 'Direction Générale des Impôts'),
('DGD', 'Direction Générale des Douanes'),
('ZES', 'Zone Économique Spéciale'),
('ZFI', 'Zone Franche Industrielle'),
('PP', 'Produits Pétroliers'),
('PTF', 'Partenaires Techniques et Financiers');

INSERT INTO glossaire (terme, definition) VALUES
('Budget', 'Document qui prévoit et autorise les recettes et les dépenses de l’État.'),
('Déficit budgétaire', 'Situation où les dépenses publiques sont supérieures aux recettes.'),
('Dette publique', 'Montant total emprunté par l’État auprès des créanciers.'),
('Investissement public', 'Dépense destinée à construire ou améliorer des infrastructures.'),
('Recette fiscale', 'Ressource financière provenant des impôts et taxes.'),
('Recette non fiscale', 'Ressource de l’État non issue des impôts, comme les dividendes.'),
('Dépense publique', 'Sommes dépensées par l’État pour financer ses activités.'),
('Subvention', 'Aide financière accordée par l’État.'),
('Importation', 'Introduction de marchandises étrangères dans le pays.'),
('Exportation', 'Vente de produits nationaux vers l’étranger.'),
('Dette extérieure', 'Partie de la dette contractée auprès de créanciers étrangers.'),
('Dette intérieure', 'Dette de l’État contractée auprès de créanciers nationaux.'),
('Croissance économique', 'Augmentation de la production de richesses d’un pays.'),
('Inflation', 'Augmentation générale des prix des biens et services.'),
('Solde primaire', 'Solde budgétaire hors paiement des intérêts de la dette.')