SELECT
tb_produit.Nom_produit AS Nom_produit,SUM(tb_mouvements_stock.quantite) AS Qte_entree 

FROM
tb_mouvements_stock,tb_lots_produit,tb_produit
WHERE
   tb_mouvements_stock.type_mouvement=1
	And
	tb_mouvements_stock.id_lot_produit =tb_lots_produit.id_lot_produit
		AND
	tb_mouvements_stock.id_produit =tb_produit.id_produit


 GROUP BY tb_produit.id_produit