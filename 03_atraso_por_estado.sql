SELECT c.customer_state AS estado,
       COUNT(*) AS entregas,
       ROUND(100.0 * SUM(date(o.order_delivered_customer_date) >
             date(o.order_estimated_delivery_date)) / COUNT(*), 1) AS pct_atraso
FROM olist_orders_dataset o
JOIN olist_customers_dataset c ON c.customer_id = o.customer_id
WHERE o.order_delivered_customer_date <> ''
GROUP BY estado
ORDER BY pct_atraso DESC;