--  elenco degli utensili attualmente montati (removed_at IS NULL) per macchina/pocket, con seriale macchina e dati utensile; ordinati per serial_no e pocket
SELECT m.serial_no,
    l.pocket_no,
    t.code,
    t.type,
    l.mounted_at
FROM machine_tool_loadouts l
    JOIN machines m USING (machine_id)
    JOIN tools t USING (tool_id)
WHERE l.removed_at IS NULL
ORDER BY m.serial_no,
    l.pocket_no;
--  storico per macchina=1: per ciascun pocket mostra il primo montaggio e l’ultimo momento noto (usa COALESCE(removed_at, NOW()) per includere gli utensili ancora montati)
SELECT pocket_no,
    MIN(mounted_at) AS first_mount,
    MAX(COALESCE(removed_at, NOW())) AS last_seen
FROM machine_tool_loadouts
WHERE machine_id = 1
GROUP BY pocket_no
ORDER BY pocket_no;