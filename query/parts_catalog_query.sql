--  ricerca full-text nei pezzi: trova descrizioni che contengono "supporto", "alluminio" e prefisso "fres*" (usa indice FULLTEXT)
SELECT part_id,
    code,
    description
FROM parts_catalog
WHERE MATCH(description) AGAINST ('+supporto +alluminio +fres*' IN BOOLEAN MODE)
ORDER BY part_id
LIMIT 10;
--  estrae dimensioni dal JSON (x,y) come colonne insieme a tolleranza e finitura; prime 10 righe ordinate per part_id
SELECT code,
    JSON_EXTRACT(dimensions_mm, '$.x') AS dim_x,
    JSON_EXTRACT(dimensions_mm, '$.y') AS dim_y,
    tolerance_um,
    surface_finish_ra_um
FROM parts_catalog
ORDER BY part_id
LIMIT 10;
--  elenca i pezzi con il nome del materiale tramite join su materials; prime 10 righe
SELECT pc.code,
    pc.description,
    m.name AS material
FROM parts_catalog pc
    JOIN materials m USING(material_id)
ORDER BY pc.part_id
LIMIT 10;