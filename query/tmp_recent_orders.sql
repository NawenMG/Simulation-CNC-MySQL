-- Tabella Temporanea in RAM
CREATE TEMPORARY TABLE tmp_recent_orders (
    order_id BIGINT UNSIGNED PRIMARY KEY,
    customer_id BIGINT UNSIGNED,
    created DATETIME,
    INDEX idx_customer USING HASH (customer_id)
) ENGINE = MEMORY;
-- Seed
INSERT INTO tmp_recent_orders (order_id, customer_id, created)
VALUES (2001, 200, NOW() - INTERVAL 8 MINUTE),
    (2002, 201, NOW() - INTERVAL 6 MINUTE),
    (2003, 200, NOW() - INTERVAL 4 MINUTE),
    (2004, 202, NOW() - INTERVAL 2 MINUTE);
-- Query
SELECT order_id,
    created
FROM tmp_recent_orders
WHERE customer_id = 200;
TRUNCATE TABLE tmp_recent_orders;
-- Analisi della query
EXPLAIN ANALYZE
SELECT order_id,
    created
FROM tmp_recent_orders
WHERE customer_id = 200;
TRUNCATE TABLE tmp_recent_orders;
-- rapido refresh in RAM