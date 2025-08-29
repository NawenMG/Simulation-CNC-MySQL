-- 1) v_open_work: piano lavori sintetico
--  mostra i work orders aperti (scheduled/running) con info ordine/macchina, ordinati per inizio pianificato; limita a 15 righe
SELECT *
FROM v_open_work
ORDER BY planned_start
LIMIT 15;
-- 2) v_machine_utilization: minuti corsa per macchina (completati)
--  minuti totali di esecuzione per macchina sommando i WO completati; ordina dalla macchina più utilizzata
SELECT *
FROM v_machine_utilization
ORDER BY minutes_run DESC;