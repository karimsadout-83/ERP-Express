SELECT tb_produit.Nom_produit,tb_stock.qte_en_stock AS qte_en_stock,tb_lots_produit.num_lot 
FROM
tb_produit,tb_stock,tb_lots_produit 
WHERE tb_stock.id_produit =tb_produit.id_produit
AND tb_stock.id_lot_produit=tb_lots_produit.id_lot_produit
order BY tb_produit.id_produit
 