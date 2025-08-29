--  unisce machines a machine_types e filtra i tipi che supportano il materiale "steel" (JSON_CONTAINS su capability.materials); mostra serial, nome tipo e feed max dal JSON
SELECT m.serial_no,
    mt.name AS type_name,
    JSON_EXTRACT(mt.capability, '$.max_feed_mm_min') AS max_feed
FROM machines m
    JOIN machine_types mt USING (machine_type_id)
WHERE JSON_CONTAINS(
        JSON_EXTRACT(mt.capability, '$.materials'),
        JSON_QUOTE('steel')
    );
--  ricerca FULLTEXT su vendor+model (boolean mode): deve contenere "DMG" e modello con prefisso "DMU*"
SELECT serial_no,
    vendor,
    model
FROM machines
WHERE MATCH (vendor, model) AGAINST ('+DMG +DMU*' IN BOOLEAN MODE);
--  elenco macchine per plant con relativo stato, usando JOIN su plants; ordinato per nome plant e seriale macchina
SELECT p.name AS plant,
    m.serial_no,
    m.status
FROM machines m
    JOIN plants p USING (plant_id)
ORDER BY plant,
    serial_no;