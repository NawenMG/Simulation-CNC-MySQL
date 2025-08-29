-- variabili: punto di riferimento (Duomo Milano) e raggio di ricerca in metri
SET @lat = 45.4642,
    @lon = 9.1900,
    @r = 30000;
--  plants entro 30 km dal Duomo, con distanza sferica (metri) calcolata su SRID 4326; ordinate per distanza crescente
SELECT plant_id,
    name,
    ST_Distance_Sphere(
        geo,
        ST_SRID(POINT(@lon, @lat), 4326)
    ) AS dist_m
FROM plants
WHERE ST_Distance_Sphere(geo, ST_SRID(POINT(@lon, @lat), 4326)) <= @r
ORDER BY dist_m;
--  plant più vicina al punto di riferimento (minima distanza sferica)
SELECT plant_id,
    name
FROM plants
ORDER BY ST_Distance_Sphere(geo, ST_SRID(POINT(@lon, @lat), 4326))
LIMIT 1;
--  filtro per bounding box ±0.5° attorno al punto (uso MBRWithin su poligono WKT; confronto rettangolare su proiezione geografica)
SELECT plant_id,
    name
FROM plants
WHERE MBRWithin(
        geo,
        ST_GeomFromText(
            CONCAT(
                'POLYGON((',
                @lon - 0.5,
                ' ',
                @lat - 0.5,
                ',',
                @lon + 0.5,
                ' ',
                @lat - 0.5,
                ',',
                @lon + 0.5,
                ' ',
                @lat + 0.5,
                ',',
                @lon - 0.5,
                ' ',
                @lat + 0.5,
                ',',
                @lon - 0.5,
                ' ',
                @lat - 0.5,
                '))'
            ),
            4326
        )
    );