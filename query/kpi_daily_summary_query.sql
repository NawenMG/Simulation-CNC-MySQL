-- mostra le 20 righe più recenti con macchine a maggior runtime; ordina per giorno (desc) e poi per runtime_min (desc)
SELECT day,
    machine_id,
    runtime_min,
    produced_qty,
    scrap_qty
FROM kpi_daily_summary
ORDER BY day DESC,
    runtime_min DESC
LIMIT 20;
--  aggrega KPI per giorno e plant (somma produzione, scarti e runtime) e ordina per giorno (desc) e plant
SELECT day,
    plant_id,
    SUM(produced_qty) AS prod,
    SUM(scrap_qty) AS scrap,
    SUM(runtime_min) AS runtime
FROM kpi_daily_summary
GROUP BY day,
    plant_id
ORDER BY day DESC,
    plant_id;