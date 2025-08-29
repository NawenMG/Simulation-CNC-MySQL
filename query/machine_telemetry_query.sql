--  ultime 50 letture di telemetria della macchina 1, ordinate dal più recente (sfrutta idx_tel_machine_ts se presente)
SELECT machine_id,
    ts,
    state,
    spindle_rpm,
    feed_mm_min,
    load_pct
FROM machine_telemetry
WHERE machine_id = 1
ORDER BY ts DESC
LIMIT 50;
--  per ogni macchina e per ogni ora negli ultimi 2 giorni, conta quante letture sono in stato 'running' (finestra su bucket orari)
WITH t AS (
    SELECT machine_id,
        ts,
        state
    FROM machine_telemetry
    WHERE ts >= NOW() - INTERVAL 2 DAY
)
SELECT machine_id,
    DATE_FORMAT(ts, '%Y-%m-%d %H:00:00') AS hour_bucket,
    SUM(state = 'running') OVER (
        PARTITION BY machine_id,
        DATE_FORMAT(ts, '%Y-%m-%d %H:00:00')
    ) AS running_ticks_in_hour
FROM t
ORDER BY machine_id,
    hour_bucket
LIMIT 500;
--  trend della temperatura media oraria per macchina (bucket su ora, AVG per bucket) ordinato per macchina e ora
SELECT machine_id,
    DATE_FORMAT(ts, '%Y-%m-%d %H:00:00') AS hour_bucket,
    ROUND(AVG(temperature_c), 2) AS avg_temp_c
FROM machine_telemetry
GROUP BY machine_id,
    hour_bucket
ORDER BY machine_id,
    hour_bucket
LIMIT 500;