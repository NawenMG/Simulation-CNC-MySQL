-- non eseguirla su vscode ma su due sessioni separate su phpMyAdmin
-- Sessione A
--  apre una transazione esplicita: le modifiche restano invisibili alle altre sessioni finché non fai COMMIT
START TRANSACTION;
--  imposta lo stato della macchina 1 a 'setup' ma NON lo rende ancora visibile alle altre sessioni (row version non committata)
UPDATE machines
SET status = 'setup'
WHERE machine_id = 1;
--  NON committare subito: finché resta aperta, le altre sessioni continuano a vedere l’ultimo valore COMMITTATO
-- COMMIT; -- QUANDO VOGLIO AGGIORNARE A TUTTE LE SESSIONI I RISULTATI
-- Sessione B
--  legge lo stato “vecchio” finché A non fa COMMIT (con autocommit ON vede solo dati già committati)
--  se in B apri START TRANSACTION (REPEATABLE READ), tutti i SELECT nella stessa transazione vedranno lo stesso snapshot anche dopo il COMMIT di A
SELECT machine_id,
    status
FROM machines
WHERE machine_id = 1;