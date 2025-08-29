--  elenca i materiali di categoria "metal" ordinati per densità decrescente (più densi in cima)
SELECT name,
    density_kg_m3
FROM materials
WHERE category = 'metal'
ORDER BY density_kg_m3 DESC;
--  calcola la densità media per categoria (ignorando i NULL) e ordina le categorie per media decrescente
SELECT category,
    ROUND(AVG(density_kg_m3), 1) AS avg_density
FROM materials
GROUP BY category
ORDER BY avg_density DESC;
--  controllo qualità per i metalli: mostra quelli con durezza Vickers tra 100 e 250; uso di HAVING come filtro di range (demo)
SELECT name,
    hardness_vickers
FROM materials
WHERE category = 'metal'
HAVING hardness_vickers BETWEEN 100 AND 250;