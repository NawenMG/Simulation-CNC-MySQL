--  Sanity check: conta quante tabelle esistono nello schema factory_cnc
SELECT 'SANITY' AS step,
    COUNT(*) AS tables_in_schema
FROM information_schema.tables
WHERE table_schema = 'factory_cnc';
-- Forza kpi_daily_summary ad usare InnoDB (necessario per i trigger transazionali)
ALTER TABLE factory_cnc.kpi_daily_summary ENGINE = InnoDB;
-- Verifica l’engine della tabella KPI dopo l’ALTER
SELECT 'A) KPI engine' AS step,
    t.ENGINE AS kpi_engine
FROM information_schema.tables t
WHERE t.table_schema = 'factory_cnc'
    AND t.table_name = 'kpi_daily_summary';
-- Inserisce un nuovo work order “scheduled” prendendo MIN(order_item_id) e MIN(machine_id); calcola planned_end con fn_estimated_end
INSERT INTO factory_cnc.work_orders (
        order_item_id,
        machine_id,
        planned_start,
        planned_end,
        setup_minutes,
        cycle_time_sec,
        state,
        parameters
    )
SELECT i.order_item_id,
    m.machine_id,
    NOW() + INTERVAL 30 MINUTE,
    factory_cnc.fn_estimated_end(NOW() + INTERVAL 30 MINUTE, 10, 40, 120),
    10,
    40,
    'scheduled',
    JSON_OBJECT('planned_qty', 120)
FROM (
        SELECT MIN(order_item_id) AS order_item_id
        FROM factory_cnc.sales_order_items
    ) i
    CROSS JOIN (
        SELECT MIN(machine_id) AS machine_id
        FROM factory_cnc.machines
    ) m;
-- Ricava in modo deterministico l’ID dell’ultimo WO creato per quella (order_item_id, machine_id)
SELECT 'B) last WO for (min item, min machine)' AS step,
    MAX(wo.wo_id) AS wo_id_inserted
FROM factory_cnc.work_orders wo
WHERE wo.order_item_id = (
        SELECT MIN(order_item_id)
        FROM factory_cnc.sales_order_items
    )
    AND wo.machine_id = (
        SELECT MIN(machine_id)
        FROM factory_cnc.machines
    );
-- Verifica che il WO sia visibile nella vista dei lavori aperti v_open_work
SELECT 'C) open work row' AS step,
    v.*
FROM factory_cnc.v_open_work v
    JOIN (
        SELECT MAX(wo_id) AS wo_id
        FROM factory_cnc.work_orders
        WHERE order_item_id = (
                SELECT MIN(order_item_id)
                FROM factory_cnc.sales_order_items
            )
            AND machine_id = (
                SELECT MIN(machine_id)
                FROM factory_cnc.machines
            )
    ) x ON x.wo_id = v.wo_id;
-- Completa il WO (imposta actual_start/actual_end/scrap/state); il trigger aggiorna kpi_daily_summary
UPDATE factory_cnc.work_orders wo
    JOIN (
        SELECT MAX(wo_id) AS wo_id
        FROM factory_cnc.work_orders
        WHERE order_item_id = (
                SELECT MIN(order_item_id)
                FROM factory_cnc.sales_order_items
            )
            AND machine_id = (
                SELECT MIN(machine_id)
                FROM factory_cnc.machines
            )
    ) x ON x.wo_id = wo.wo_id
SET wo.actual_start = NOW() - INTERVAL 90 MINUTE,
    wo.actual_end = NOW(),
    wo.scrap_qty = 5,
    wo.state = 'completed';
-- Mostra quante righe sono state modificate dall’UPDATE precedente
SELECT 'D) rows updated' AS step,
    ROW_COUNT() AS rows_changed;
-- Legge le ultime 10 righe KPI per verificare l’aggiornamento effettuato dal trigger
SELECT 'E) KPI top 10' AS step,
    k.*
FROM factory_cnc.kpi_daily_summary k
ORDER BY k.day DESC,
    k.plant_id,
    k.machine_id
LIMIT 10;
--  Fine demo end-to-end (timbro tempo chiusura)
SELECT 'DONE' AS step,
    NOW() AS finished_at;