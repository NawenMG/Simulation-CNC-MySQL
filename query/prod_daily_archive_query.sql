--  HEATMAP sintetica: pivot degli ultimi 7 giorni (d_6..d_0) con pezzi netti (produced_qty - scrap_qty) per macchina
SELECT machine_id,
    SUM(
        CASE
            WHEN day = CURDATE() - INTERVAL 6 DAY THEN produced_qty - scrap_qty
        END
    ) AS d_6,
    SUM(
        CASE
            WHEN day = CURDATE() - INTERVAL 5 DAY THEN produced_qty - scrap_qty
        END
    ) AS d_5,
    SUM(
        CASE
            WHEN day = CURDATE() - INTERVAL 4 DAY THEN produced_qty - scrap_qty
        END
    ) AS d_4,
    SUM(
        CASE
            WHEN day = CURDATE() - INTERVAL 3 DAY THEN produced_qty - scrap_qty
        END
    ) AS d_3,
    SUM(
        CASE
            WHEN day = CURDATE() - INTERVAL 2 DAY THEN produced_qty - scrap_qty
        END
    ) AS d_2,
    SUM(
        CASE
            WHEN day = CURDATE() - INTERVAL 1 DAY THEN produced_qty - scrap_qty
        END
    ) AS d_1,
    SUM(
        CASE
            WHEN day = CURDATE() THEN produced_qty - scrap_qty
        END
    ) AS d_0
FROM prod_part_daily
WHERE day >= CURDATE() - INTERVAL 6 DAY
GROUP BY machine_id
ORDER BY machine_id;
--  Mix produttivo per plant nell’ultimo mese: quota % per part_id sul totale plant (usa finestra per denominatore)
SELECT plant_id,
    part_id,
    ROUND(
        100 * SUM(produced_qty) / NULLIF(
            SUM(SUM(produced_qty)) OVER (PARTITION BY plant_id),
            0
        ),
        2
    ) AS mix_pct
FROM prod_part_daily
WHERE day >= CURDATE() - INTERVAL 30 DAY
GROUP BY plant_id,
    part_id
ORDER BY plant_id,
    mix_pct DESC;
--  Throughput medio per macchina negli ultimi 14 giorni: pezzi netti/ora (gestione divisione per zero con NULLIF)
SELECT machine_id,
    ROUND(
        SUM(produced_qty - scrap_qty) / NULLIF(SUM(runtime_min) / 60, 0),
        2
    ) AS throughput_ph,
    SUM(runtime_min) AS runtime_min
FROM prod_part_daily
WHERE day >= CURDATE() - INTERVAL 14 DAY
GROUP BY machine_id
ORDER BY throughput_ph DESC;