--  seleziona i tipi macchina con velocità massima ≥ 20.000 (usa la colonna generata/indicizzata max_rpm) e mostra anche il JSON capability
SELECT name,
    max_rpm,
    capability
FROM machine_types
WHERE max_rpm >= 20000;
--  estrae l’array dei materiali dal JSON capability per ogni tipo macchina
SELECT name,
    JSON_EXTRACT(capability, '$.materials') AS materials
FROM machine_types;
--  ricerca FULLTEXT sul nome: “Centro” + prefisso “5*” (boolean mode), calcola lo score e ordina per rilevanza
SELECT name,
    MATCH(name) AGAINST ('+Centro +5*' IN BOOLEAN MODE) AS score
FROM machine_types
WHERE MATCH(name) AGAINST ('+Centro +5*' IN BOOLEAN MODE)
ORDER BY score DESC;