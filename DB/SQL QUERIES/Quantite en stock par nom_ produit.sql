SELECT
tb_produit.Nom_produit AS Nom_produit,SUM(tb_stock.qte_en_stock) AS qte_en_stock 


FROM
tb_stock,tb_lots_produit,tb_produit
WHERE
	tb_stock.id_lot_produit =tb_lots_produit.id_lot_produit
		AND
	tb_stock.id_produit =tb_produit.id_produit


 GROUP BY tb_produit.Nom_produit ORDER BY tb_produit.id_produit