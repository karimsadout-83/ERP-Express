-- Script généré par WINDEV le 10/11/2024 10:49:26
-- Tables de l'analyse ERPexpress.wda
-- pour MySQL

-- Suppression de la table tb_categorie_produit
DROP TABLE `tb_categorie_produit` ;
-- Création de la table tb_categorie_produit
CREATE TABLE `tb_categorie_produit` (
    `id_categorie_produit` INTEGER  PRIMARY KEY ,
    `Nom_categorie_produit` LONGTEXT CHARACTER SET ucs2 ,
    `Reference_categorie` LONGTEXT CHARACTER SET ucs2 ,
    `cree_par` LONGTEXT CHARACTER SET ucs2 ,
    `date_creation` LONGTEXT CHARACTER SET ucs2 ,
    `modifie_par` LONGTEXT CHARACTER SET ucs2 ,
    `date_modification` LONGTEXT CHARACTER SET ucs2 );

-- Suppression de la table tb_client
DROP TABLE `tb_client` ;
-- Création de la table tb_client
CREATE TABLE `tb_client` (
    `id_client` INTEGER  PRIMARY KEY ,
    `id_depot` INTEGER DEFAULT 0,
    `id_type_client` INTEGER  NOT NULL  DEFAULT 0,
    `code_client` NVARCHAR(50) ,
    `nom_client` NVARCHAR(50) ,
    `adresse` NVARCHAR(50) ,
    `ville` NVARCHAR(50) ,
    `code_postal` NVARCHAR(50) ,
    `wilaya` NVARCHAR(50) ,
    `Contact` NVARCHAR(50) ,
    `tel` NVARCHAR(50) ,
    `fax` NVARCHAR(50) ,
    `mobile` NVARCHAR(50) ,
    `email` NVARCHAR(50) ,
    `note` NVARCHAR(200) ,
    `num_rc_client` NVARCHAR(50) ,
    `identif_fiscal` NVARCHAR(50) ,
    `nis` NVARCHAR(50) ,
    `article_imopsition` NVARCHAR(50) ,
    `compte_bancaire` NVARCHAR(50) ,
    `remise_client` TINYINT DEFAULT 0,
    `sold_max` NUMERIC(24,6) DEFAULT 0,
    `Solde_initial` NUMERIC(24,6) DEFAULT 0,
    `bloque` TINYINT DEFAULT 0,
    `exonere_tva` TINYINT DEFAULT 0,
    `adresse_livraison` NVARCHAR(50) ,
    `remarques` NVARCHAR(200) ,
    `cree_par` NVARCHAR(50) ,
    `date_creation` NVARCHAR(50) ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` NVARCHAR(50) ,
    `agent_associe` NVARCHAR(50) );
CREATE INDEX `WDIDX_tb_client_id_depot` ON `tb_client` (`id_depot`);
CREATE INDEX `WDIDX_tb_client_id_type_client` ON `tb_client` (`id_type_client`);

-- Suppression de la table tb_colisage_produit
DROP TABLE `tb_colisage_produit` ;
-- Création de la table tb_colisage_produit
CREATE TABLE `tb_colisage_produit` (
    `id_colisage_produit` INTEGER  PRIMARY KEY ,
    `id_unite_produit` INTEGER DEFAULT 0,
    `type_colisage_produit` NVARCHAR(50) ,
    `nbr_unite_par_colis` NUMERIC(24,6) DEFAULT 0,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP );
CREATE INDEX `WDIDX_tb_colisage_produit_id_unite_produit` ON `tb_colisage_produit` (`id_unite_produit`);

-- Suppression de la table tb_comptabilite_client
DROP TABLE `tb_comptabilite_client` ;
-- Création de la table tb_comptabilite_client
CREATE TABLE `tb_comptabilite_client` (
    `id_comptabilite_client` INTEGER  PRIMARY KEY ,
    `id_client` INTEGER  NOT NULL  DEFAULT 0,
    `debit` NUMERIC(24,6) DEFAULT 0,
    `credit` NUMERIC(24,6) DEFAULT 0,
    `avannce` NUMERIC(24,6) DEFAULT 0,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP );
CREATE INDEX `WDIDX_tb_comptabilite_client_id_client` ON `tb_comptabilite_client` (`id_client`);

-- Suppression de la table tb_depot
DROP TABLE `tb_depot` ;
-- Création de la table tb_depot
CREATE TABLE `tb_depot` (
    `id_depot` INTEGER  PRIMARY KEY ,
    `code_depot` NVARCHAR(50) ,
    `nom_depot` NVARCHAR(50) ,
    `responsable_depot` NVARCHAR(50) ,
    `adresse` NVARCHAR(50) ,
    `ville` NVARCHAR(50) ,
    `wilaya` NVARCHAR(50) ,
    `tel` NVARCHAR(50) ,
    `mobile` NVARCHAR(50) ,
    `fax` NVARCHAR(50) ,
    `email` NVARCHAR(50) ,
    `note` NVARCHAR(200) ,
    `num_rc_depot` NVARCHAR(50) ,
    `identif_fiscal` NVARCHAR(50) ,
    `nis` NVARCHAR(50) ,
    `article_imopsition` NVARCHAR(50) ,
    `banque` NVARCHAR(50) ,
    `rib` NVARCHAR(50) ,
    `compte_bancaire` NVARCHAR(50) ,
    `Facture_Counter` INTEGER  NOT NULL  DEFAULT 0,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP ,
    `Siteweb` NVARCHAR(50) );

-- Suppression de la table tb_employee
DROP TABLE `tb_employee` ;
-- Création de la table tb_employee
CREATE TABLE `tb_employee` (
    `id_emp` INTEGER  PRIMARY KEY ,
    `Nom_Prenom` NVARCHAR(50)  NOT NULL ,
    `Poste` NVARCHAR(50)  NOT NULL ,
    `id_depot` INTEGER  NOT NULL  DEFAULT 0);
CREATE INDEX `WDIDX_tb_employee_Nom_Prenom` ON `tb_employee` (`Nom_Prenom`);
CREATE INDEX `WDIDX_tb_employee_id_depot` ON `tb_employee` (`id_depot`);

-- Suppression de la table tb_facture
DROP TABLE `tb_facture` ;
-- Création de la table tb_facture
CREATE TABLE `tb_facture` (
    `id_facture` BIGINT  NOT NULL  UNIQUE  DEFAULT 0,
    `Num_Facture` NVARCHAR(50) ,
    `Date_Facture` DATE ,
    `Type_Facture` NVARCHAR(50) ,
    `id_depot` INTEGER ,
    `id_client` INTEGER DEFAULT 0,
    `Total_HT` NUMERIC(24,6) DEFAULT 0,
    `Total_TVA` NUMERIC(24,6) DEFAULT 0,
    `Total_Remise` NUMERIC(24,6) DEFAULT 0,
    `Total_Remise_Client` NUMERIC(24,6) DEFAULT 0,
    `Total_TTC` NUMERIC(24,6) DEFAULT 0,
    `Mode_payment` NVARCHAR(50) ,
    `Details_Payment` NVARCHAR(50) ,
    `Rest_a_Payer` NUMERIC(24,6) DEFAULT 0,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP ,
    `Update_Count` INTEGER ,
    `Versement` NUMERIC(24,6) DEFAULT 0);
CREATE INDEX `WDIDX_tb_facture_Num_Facture` ON `tb_facture` (`Num_Facture`);
CREATE INDEX `WDIDX_tb_facture_Date_Facture` ON `tb_facture` (`Date_Facture`);
CREATE INDEX `WDIDX_tb_facture_Type_Facture` ON `tb_facture` (`Type_Facture`);
CREATE INDEX `WDIDX_tb_facture_id_depot` ON `tb_facture` (`id_depot`);
CREATE INDEX `WDIDX_tb_facture_id_client` ON `tb_facture` (`id_client`);

-- Suppression de la table tb_familles_produit
DROP TABLE `tb_familles_produit` ;
-- Création de la table tb_familles_produit
CREATE TABLE `tb_familles_produit` (
    `id_familles_produits` INTEGER  PRIMARY KEY ,
    `id_categorie_produit` INTEGER ,
    `nom_famille_produit` NVARCHAR(50) ,
    `cree_par` NVARCHAR(50) ,
    `date_creation` NVARCHAR(50) ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` NVARCHAR(50) );
CREATE INDEX `WDIDX_tb_familles_produit_id_categorie_produit` ON `tb_familles_produit` (`id_categorie_produit`);

-- Suppression de la table tb_fournisseur
DROP TABLE `tb_fournisseur` ;
-- Création de la table tb_fournisseur
CREATE TABLE `tb_fournisseur` (
    `id_fournisseur` INTEGER  PRIMARY KEY ,
    `code_fournisseur` LONGTEXT CHARACTER SET ucs2 ,
    `nom_fournisseur` LONGTEXT CHARACTER SET ucs2 ,
    `adresse` LONGTEXT CHARACTER SET ucs2 ,
    `pays` LONGTEXT CHARACTER SET ucs2 ,
    `contact` LONGTEXT CHARACTER SET ucs2 ,
    `tel` LONGTEXT CHARACTER SET ucs2 ,
    `mobile` LONGTEXT CHARACTER SET ucs2 ,
    `fax` LONGTEXT CHARACTER SET ucs2 ,
    `email` LONGTEXT CHARACTER SET ucs2 ,
    `siteweb` LONGTEXT CHARACTER SET ucs2 ,
    `note` LONGTEXT CHARACTER SET ucs2 ,
    `num_rc_fournisseur` LONGTEXT CHARACTER SET ucs2 ,
    `identif_fiscal` LONGTEXT CHARACTER SET ucs2 ,
    `nis` LONGTEXT CHARACTER SET ucs2 ,
    `article_imopsition` LONGTEXT CHARACTER SET ucs2 ,
    `compte_bancaire` LONGTEXT CHARACTER SET ucs2 ,
    `rib` LONGTEXT CHARACTER SET ucs2 ,
    `cree_par` LONGTEXT CHARACTER SET ucs2 ,
    `date_creation` LONGTEXT CHARACTER SET ucs2 ,
    `modifie_par` LONGTEXT CHARACTER SET ucs2 ,
    `date_modification` LONGTEXT CHARACTER SET ucs2 );

-- Suppression de la table tb_ligne_facture
DROP TABLE `tb_ligne_facture` ;
-- Création de la table tb_ligne_facture
CREATE TABLE `tb_ligne_facture` (
    `id_ligne_facture` INTEGER  PRIMARY KEY ,
    `id_facture` INTEGER  NOT NULL  DEFAULT 0,
    `id_client` INTEGER  NOT NULL  DEFAULT 0,
    `id_produit` INTEGER DEFAULT 0,
    `id_lot_produit` INTEGER  NOT NULL  DEFAULT 0,
    `Unite` NVARCHAR(5)  NOT NULL  DEFAULT 'U',
    `Quantite` NUMERIC(24,6) DEFAULT 0,
    `Prix_U_HT` NUMERIC(24,6) DEFAULT 0,
    `Taux_TVA` INTEGER DEFAULT 0,
    `Prix_U_TTC` NUMERIC(24,6) DEFAULT 0,
    `Montant_TVA` NUMERIC(24,6) DEFAULT 0,
    `Montant_HT` NUMERIC(24,6) DEFAULT 0,
    `Taux_Remise` NUMERIC(24,6) DEFAULT 0,
    `Montant_Remise` NUMERIC(24,6)  NOT NULL  DEFAULT 0,
    `Montant_TTC` NUMERIC(24,6) DEFAULT 0,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP );
CREATE INDEX `WDIDX_tb_ligne_facture_id_facture` ON `tb_ligne_facture` (`id_facture`);
CREATE INDEX `WDIDX_tb_ligne_facture_id_client` ON `tb_ligne_facture` (`id_client`);
CREATE INDEX `WDIDX_tb_ligne_facture_id_produit` ON `tb_ligne_facture` (`id_produit`);
CREATE INDEX `WDIDX_tb_ligne_facture_id_lot_produit` ON `tb_ligne_facture` (`id_lot_produit`);

-- Suppression de la table tb_lots_produit
DROP TABLE `tb_lots_produit` ;
-- Création de la table tb_lots_produit
CREATE TABLE `tb_lots_produit` (
    `id_lot_produit` INTEGER  PRIMARY KEY ,
    `num_lot` NVARCHAR(100) DEFAULT '0',
    `id_produit` INTEGER DEFAULT 0,
    `id_colisage` INTEGER  NOT NULL  DEFAULT 0,
    `date_arrivage` DATE ,
    `quantite_par_lot` INTEGER DEFAULT 0,
    `date_FAB` DATE ,
    `date_PER` DATE ,
    `date_Recolte` DATE ,
    `date_fermeture` DATE ,
    `lot_bloque` TINYINT DEFAULT 0,
    `pays_origine` NVARCHAR(200) ,
    `id_unite` INTEGER DEFAULT 0,
    `prix_u_HT` NUMERIC(24,6) ,
    `id_TVA` INTEGER ,
    `prix_u_TTC` NUMERIC(24,6) ,
    `produit_bloque` TINYINT ,
    `REMISE` TINYINT ,
    `Taux_REMISE` NUMERIC(24,6) ,
    `REMISE_ANNUELLE` TINYINT ,
    `Promo` TINYINT ,
    `remarques` NVARCHAR(100)  NOT NULL ,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifier_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP ,
    `prix_achat` NUMERIC(24,6)  NOT NULL  DEFAULT 0);
CREATE INDEX `WDIDX_tb_lots_produit_num_lot` ON `tb_lots_produit` (`num_lot`);
CREATE INDEX `WDIDX_tb_lots_produit_id_produit` ON `tb_lots_produit` (`id_produit`);
CREATE INDEX `WDIDX_tb_lots_produit_id_colisage` ON `tb_lots_produit` (`id_colisage`);
CREATE INDEX `WDIDX_tb_lots_produit_id_unite` ON `tb_lots_produit` (`id_unite`);

-- Suppression de la table tb_mode_payment
DROP TABLE `tb_mode_payment` ;
-- Création de la table tb_mode_payment
CREATE TABLE `tb_mode_payment` (
    `id_mode_payment` INTEGER  PRIMARY KEY ,
    `mode_payment` NVARCHAR(50) ,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP );

-- Suppression de la table tb_mouvements_stock
DROP TABLE `tb_mouvements_stock` ;
-- Création de la table tb_mouvements_stock
CREATE TABLE `tb_mouvements_stock` (
    `id_mouvements_stock` INTEGER  PRIMARY KEY ,
    `id_depot` INTEGER DEFAULT 0,
    `date_mouvement` DATE ,
    `type_mouvement` TINYINT DEFAULT 0,
    `motif_mouvement` NVARCHAR(50) ,
    `id_produit` INTEGER DEFAULT 0,
    `id_lot_produit` INTEGER DEFAULT 0,
    `quantite` NUMERIC(15,2) DEFAULT 0,
    `Status` TINYINT ,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP );
CREATE INDEX `WDIDX_tb_mouvements_stock_id_depot` ON `tb_mouvements_stock` (`id_depot`);
CREATE INDEX `WDIDX_tb_mouvements_stock_id_produit` ON `tb_mouvements_stock` (`id_produit`);
CREATE INDEX `WDIDX_tb_mouvements_stock_id_lot_produit` ON `tb_mouvements_stock` (`id_lot_produit`);
CREATE INDEX `WDIDX_tb_mouvements_stock_date_creation` ON `tb_mouvements_stock` (`date_creation`);
CREATE INDEX `WDIDX_tb_mouvements_stock_date_modification` ON `tb_mouvements_stock` (`date_modification`);

-- Suppression de la table tb_permissions
DROP TABLE `tb_permissions` ;
-- Création de la table tb_permissions
CREATE TABLE `tb_permissions` (
    `id_permission` INTEGER  PRIMARY KEY ,
    `id_user` INTEGER  NOT NULL  DEFAULT 0,
    `PAGE_NAME` NVARCHAR(50)  NOT NULL ,
    `ACSSES_PAGE` TINYINT  NOT NULL  DEFAULT 0,
    `OPT_ADD` TINYINT  NOT NULL  DEFAULT 0,
    `OPT_READ` TINYINT  NOT NULL  DEFAULT 0,
    `OPT_UPDATE` TINYINT  NOT NULL  DEFAULT 0,
    `OPT_DELETE` TINYINT  NOT NULL  DEFAULT 0,
    `OPT_SEARCH` TINYINT  NOT NULL  DEFAULT 0,
    `OPT_CONFIRM` TINYINT  NOT NULL  DEFAULT 0);

-- Suppression de la table tb_produit
DROP TABLE `tb_produit` ;
-- Création de la table tb_produit
CREATE TABLE `tb_produit` (
    `id_produit` INTEGER  PRIMARY KEY ,
    `CODE_BAR` NVARCHAR(50) ,
    `Reference_produit` NVARCHAR(50) ,
    `Nom_produit` NVARCHAR(200) ,
    `id_categorie_produit` INTEGER ,
    `id_famills_produits` INTEGER ,
    `id_fournisseur` INTEGER ,
    `id_unite_produit` INTEGER ,
    `id_colisage_produit` INTEGER ,
    `Qte_alert_produit` NUMERIC(24,6) ,
    `prix_achat_produit` NUMERIC(24,6) ,
    `prix_u_HT` NUMERIC(24,6) ,
    `id_TVA` INTEGER ,
    `prix_u_TTC` NUMERIC(24,6) ,
    `produit_bloque` TINYINT ,
    `REMISE` TINYINT ,
    `Taux_REMISE` NUMERIC(24,6) ,
    `REMISE_ANNUELLE` TINYINT ,
    `Promo` TINYINT ,
    `cree_par` NVARCHAR(50) ,
    `date_creation` NVARCHAR(50) ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` NVARCHAR(50) );
CREATE INDEX `WDIDX_tb_produit_id_TVA` ON `tb_produit` (`id_TVA`);
CREATE INDEX `WDIDX_tb_produit_id_categorie_produit2` ON `tb_produit` (`id_categorie_produit`,`id_famills_produits`,`id_fournisseur`,`id_unite_produit`,`id_colisage_produit`);

-- Suppression de la table tb_roles_users
DROP TABLE `tb_roles_users` ;
-- Création de la table tb_roles_users
CREATE TABLE `tb_roles_users` (
    `Id_roles_users` INTEGER  PRIMARY KEY ,
    `id_user` INTEGER  NOT NULL  DEFAULT 0,
    `page` NVARCHAR(50)  NOT NULL ,
    `Acceder` TINYINT  NOT NULL  DEFAULT 0,
    `Ajouter` TINYINT  NOT NULL  DEFAULT 0,
    `Modifier` TINYINT  NOT NULL  DEFAULT 0,
    `Supprimer` TINYINT  NOT NULL  DEFAULT 0,
    `imprimer` TINYINT  NOT NULL  DEFAULT 0);
CREATE INDEX `WDIDX_tb_roles_users_id_user` ON `tb_roles_users` (`id_user`);

-- Suppression de la table tb_stock
DROP TABLE `tb_stock` ;
-- Création de la table tb_stock
CREATE TABLE `tb_stock` (
    `id_stock` INTEGER  PRIMARY KEY ,
    `id_depot` INTEGER DEFAULT 0,
    `id_produit` INTEGER DEFAULT 0,
    `id_lot_produit` INTEGER DEFAULT 0,
    `qte_en_stock` INTEGER DEFAULT 0,
    `quantite_produit_bloque` INTEGER DEFAULT 0,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `date_modification` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `Remarques` NVARCHAR(200) );
CREATE INDEX `WDIDX_tb_stock_id_depot` ON `tb_stock` (`id_depot`);
CREATE INDEX `WDIDX_tb_stock_id_produit` ON `tb_stock` (`id_produit`);
CREATE INDEX `WDIDX_tb_stock_id_lot_produit` ON `tb_stock` (`id_lot_produit`);

-- Suppression de la table tb_taux_tva
DROP TABLE `tb_taux_tva` ;
-- Création de la table tb_taux_tva
CREATE TABLE `tb_taux_tva` (
    `id_tva` INTEGER  PRIMARY KEY ,
    `Taux_TVA` INTEGER  NOT NULL  DEFAULT 0);

-- Suppression de la table tb_timestamp
DROP TABLE `tb_timestamp` ;
-- Création de la table tb_timestamp
CREATE TABLE `tb_timestamp` (
    `id` INTEGER  PRIMARY KEY ,
    `NOW` TIMESTAMP  NOT NULL  DEFAULT {ts '0000-01-01 00:00:00.000'});

-- Suppression de la table tb_type_client
DROP TABLE `tb_type_client` ;
-- Création de la table tb_type_client
CREATE TABLE `tb_type_client` (
    `id_type_client` INTEGER  PRIMARY KEY ,
    `type_client` NVARCHAR(50) DEFAULT '0',
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP );

-- Suppression de la table tb_type_facture
DROP TABLE `tb_type_facture` ;
-- Création de la table tb_type_facture
CREATE TABLE `tb_type_facture` (
    `id_type_facture` INTEGER  PRIMARY KEY ,
    `type_facture` NVARCHAR(50) ,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP );

-- Suppression de la table tb_type_versement
DROP TABLE `tb_type_versement` ;
-- Création de la table tb_type_versement
CREATE TABLE `tb_type_versement` (
    `id_type_versement` INTEGER  PRIMARY KEY ,
    `type_versement` VARCHAR(50)  NOT NULL );

-- Suppression de la table tb_unite_produit
DROP TABLE `tb_unite_produit` ;
-- Création de la table tb_unite_produit
CREATE TABLE `tb_unite_produit` (
    `id_unite_produit` INTEGER  NOT NULL  UNIQUE  DEFAULT 0,
    `nom_unite_produit` NVARCHAR(50) ,
    `code_unite_produit` NVARCHAR(50) ,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP );

-- Suppression de la table tb_user
DROP TABLE `tb_user` ;
-- Création de la table tb_user
CREATE TABLE `tb_user` (
    `id_user` INTEGER  PRIMARY KEY ,
    `Nom_Prenom` NVARCHAR(50)  NOT NULL ,
    `Poste` NVARCHAR(50)  NOT NULL ,
    `id_depot` INTEGER  NOT NULL  DEFAULT 0,
    `Username` NVARCHAR(50)  NOT NULL ,
    `Password` NVARCHAR(50)  NOT NULL );
CREATE INDEX `WDIDX_tb_user_Nom_Prenom` ON `tb_user` (`Nom_Prenom`);
CREATE INDEX `WDIDX_tb_user_Poste` ON `tb_user` (`Poste`);
CREATE INDEX `WDIDX_tb_user_id_depot` ON `tb_user` (`id_depot`);

-- Suppression de la table tb_users
DROP TABLE `tb_users` ;
-- Création de la table tb_users
CREATE TABLE `tb_users` (
    `id_user` INTEGER  PRIMARY KEY ,
    `nom` NVARCHAR(50)  NOT NULL ,
    `username` NVARCHAR(50)  NOT NULL ,
    `password` NVARCHAR(50) ,
    `id_depot` INTEGER DEFAULT 0,
    `role` NVARCHAR(50) DEFAULT '0',
    `Id_roles_users` INTEGER DEFAULT 0);
CREATE INDEX `WDIDX_tb_users_id_depot` ON `tb_users` (`id_depot`);
CREATE INDEX `WDIDX_tb_users_Id_roles_users` ON `tb_users` (`Id_roles_users`);

-- Suppression de la table tb_versements_client
DROP TABLE `tb_versements_client` ;
-- Création de la table tb_versements_client
CREATE TABLE `tb_versements_client` (
    `id_versements_client` INTEGER  PRIMARY KEY ,
    `id_depot` INTEGER  NOT NULL  DEFAULT 0,
    `id_client` INTEGER DEFAULT 0,
    `num_bon_versement` NVARCHAR(11) ,
    `date_versement` DATE ,
    `montant` NUMERIC(24,6) DEFAULT 0,
    `Type_Versement` NVARCHAR(50) ,
    `motif` NVARCHAR(50) ,
    `cree_par` NVARCHAR(50) ,
    `date_creation` TIMESTAMP ,
    `modifie_par` NVARCHAR(50) ,
    `date_modification` TIMESTAMP );
CREATE INDEX `WDIDX_tb_versements_client_id_depot` ON `tb_versements_client` (`id_depot`);
CREATE INDEX `WDIDX_tb_versements_client_id_client` ON `tb_versements_client` (`id_client`);
CREATE INDEX `WDIDX_tb_versements_client_date_versement` ON `tb_versements_client` (`date_versement`);
