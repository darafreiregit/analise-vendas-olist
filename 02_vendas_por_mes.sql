SELECT strftime('%Y-%m', o.order_purchase_timestamp) AS mes,
       COUNT(DISTINCT o.order_id) AS pedidos,
       ROUND(SUM(i.price), 2) AS faturamento
FROM olist_orders_dataset o
JOIN olist_order_items_dataset i ON i.order_id = o.order_id
GROUP BY mes
ORDER BY mes;