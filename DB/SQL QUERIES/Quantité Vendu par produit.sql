SELECT
tb_produit.Nom_produit AS Nom_produit,SUM(tb_ligne_facture.Quantite) AS Qte_Vendu 
FROM
tb_ligne_facture,tb_lots_produit,tb_produit,tb_facture
WHERE
	tb_ligne_facture.id_lot_produit =tb_lots_produit.id_lot_produit
		AND
	tb_ligne_facture.id_facture=tb_facture.id_facture
	AND	
	tb_ligne_facture.id_produit =tb_produit.id_produit
   AND 
   tb_facture.Type_Facture="AVOIR CLIENT" 
 GROUP BY tb_produit.id_produit