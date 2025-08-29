-- conta gli allarmi per severità negli ultimi 30 giorni (priorità: fatal > error > warning > info)
SELECT severity,
    COUNT(*) AS events
FROM alarm_messages_archive
WHERE ts >= NOW() - INTERVAL 30 DAY
GROUP BY severity
ORDER BY FIELD(severity, 'fatal', 'error', 'warning', 'info');
-- cerca messaggi che parlano di “utensile rotto” usando FULLTEXT boolean e restituisce anche il punteggio di rilevanza
SELECT alarm_id,
    machine_id,
    ts,
    severity,
    code,
    MATCH(message) AGAINST ('+"utensile" +"rotto"' IN BOOLEAN MODE) AS score
FROM alarm_messages_archive
WHERE MATCH(message) AGAINST ('+"utensile" +"rotto"' IN BOOLEAN MODE)
ORDER BY score DESC,
    ts DESC;
-- mostra il trend giornaliero degli allarmi per macchina negli ultimi 14 giorni
SELECT DATE(ts) AS day,
    machine_id,
    COUNT(*) AS events
FROM alarm_messages_archive
WHERE ts >= CURDATE() - INTERVAL 14 DAY
GROUP BY DATE(ts),
    machine_id
ORDER BY day DESC,
    machine_id;