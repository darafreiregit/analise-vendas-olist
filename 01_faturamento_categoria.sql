SELECT  p.product_category_name AS categoria, ROUND(SUM(i.price), 2) AS faturamento
FROM olist_order_items_dataset i
JOIN olist_products_dataset p ON p.product_id = i.product_id
GROUP BY categoria
ORDER BY faturamento DESC
LIMIT 10;
