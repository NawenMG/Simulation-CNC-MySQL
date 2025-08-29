-- 1) ferma e pulisci ogni vecchia config
STOP REPLICA;
RESET REPLICA ALL;
-- 2) collega la replica al primary usando GTID auto-position
CHANGE REPLICATION SOURCE TO SOURCE_HOST = 'mysql-primary',
SOURCE_PORT = 3306,
SOURCE_USER = 'repl',
SOURCE_PASSWORD = 'replpw',
SOURCE_AUTO_POSITION = 1,
GET_SOURCE_PUBLIC_KEY = 1;
SET GLOBAL read_only = ON;
SET GLOBAL super_read_only = ON;
-- 3) avvia
START REPLICA;
-- 4) verifica rapida
SHOW REPLICA STATUS;