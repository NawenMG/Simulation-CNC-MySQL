--  Mostra le righe d’ordine con valore riga calcolato (quantity * unit_price) e stato; primi 20 per order_item_id
SELECT soi.order_item_id,
    soi.order_id,
    soi.quantity,
    soi.unit_price,
    (soi.quantity * soi.unit_price) AS line_total,
    soi.status
FROM sales_order_items soi
ORDER BY soi.order_item_id
LIMIT 20;
--  Conta gli item per stato (sfrutta l’indice idx_soi_status)
SELECT status,
    COUNT(*) AS items
FROM sales_order_items
GROUP BY status;
--  Imposta via SP l’item #1 a 'scheduled' (se era 'queued' o 'in_work') e verifica l’aggiornamento
CALL sp_update_item_status(1);
SELECT order_item_id,
    status
FROM sales_order_items
WHERE order_item_id = 1;