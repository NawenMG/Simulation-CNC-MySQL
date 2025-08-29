-- analizza piano e tempi di esecuzione per la join SOI↔SO filtrando stati ('scheduled','in_work') e ordini dell’ultimo anno (usa idx_soi_status e idx_so_dates)
EXPLAIN ANALYZE
SELECT soi.order_item_id,
    soi.status,
    so.order_date
FROM sales_order_items soi
    JOIN sales_orders so ON so.order_id = soi.order_id
WHERE soi.status IN ('scheduled', 'in_work')
    AND so.order_date BETWEEN CURDATE() - INTERVAL 365 DAY
    AND CURDATE();