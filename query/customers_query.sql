-- ricerca full-text dei clienti il cui nome contiene “Aero” (obbligatorio) e, facoltativamente, “Parts” (BOOLEAN MODE)
SELECT customer_id,
    name
FROM customers
WHERE MATCH(name) AGAINST ('+"Aero" "Parts"' IN BOOLEAN MODE);
-- elenca i clienti senza contatto e-mail (NULL o stringa vuota) per controllo qualità dati
SELECT customer_id,
    name
FROM customers
WHERE contact_email IS NULL
    OR contact_email = '';