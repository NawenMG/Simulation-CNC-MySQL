--  Elenca gli ordini ATTIVI (planned/in_progress) degli ultimi 90 giorni con nome cliente; sfrutta idx_so_status + idx_so_dates; ordina per order_date decrescente; limita a 20 righe
SELECT so.order_id,
    c.name,
    so.order_date,
    so.due_date,
    so.status
FROM sales_orders so
    JOIN customers c USING(customer_id)
WHERE so.status IN ('planned', 'in_progress')
    AND so.order_date BETWEEN CURDATE() - INTERVAL 90 DAY
    AND CURDATE()
ORDER BY so.order_date DESC
LIMIT 20;
--  Mostra gli ordini ATTIVI in ritardo (due_date < oggi) con cliente; sfrutta idx_so_status + idx_so_dates; ordina per scadenza crescente
SELECT so.order_id,
    c.name,
    so.due_date,
    so.status
FROM sales_orders so
    JOIN customers c USING(customer_id)
WHERE so.status IN ('planned', 'in_progress')
    AND so.due_date < CURDATE()
ORDER BY so.due_date;