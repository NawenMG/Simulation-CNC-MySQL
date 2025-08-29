--  Sul PRIMARIO: inserisce un record di test (“sonda”) per verificare la replica
INSERT INTO customers (name, billing_address, shipping_address)
VALUES ('ReplicaCheck', 'Addr1', 'Addr2');
--  Sulla REPLICA: controlla se la “sonda” è arrivata (ok se ritorna 1 riga con timestamp)
SELECT name,
    created_at
FROM customers
WHERE name = 'ReplicaCheck';