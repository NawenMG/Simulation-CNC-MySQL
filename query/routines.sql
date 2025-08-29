--  Stima l’orario di fine lavorazione partendo da NOW() con 12 min setup, 55 sec/ciclo e 180 pezzi (funzione deterministica)
SELECT fn_estimated_end(NOW(), 12, 55, 180) AS estimated_end;
--  Pianifica un nuovo work order per l’item #2 sulla macchina #2 (start tra 2 ore, setup 20 min, 35 sec/ciclo, 300 pezzi)
CALL sp_schedule_work_order_simple(2, 2, NOW() + INTERVAL 2 HOUR, 20, 35, 300);
--  Verifica che il WO appena pianificato compaia tra i lavori aperti per l’order_item_id = 2
SELECT *
FROM v_open_work
WHERE order_item_id = 2;