-- MySQL 8.4+
CREATE DATABASE IF NOT EXISTS factory_cnc CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE factory_cnc;
-- SEDI PRODUTTIVE CON COORDINATE GEOGRAFICHE
CREATE TABLE IF NOT EXISTS plants (
  plant_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(120) NOT NULL UNIQUE,
  address VARCHAR(255) NOT NULL,
  geo POINT NOT NULL SRID 4326,
  SPATIAL INDEX (geo)
) ENGINE = InnoDB;
-- ANAGRAFICA MATERIALI
CREATE TABLE IF NOT EXISTS materials (
  material_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL UNIQUE,
  category ENUM(
    'metal',
    'plastic',
    'wood',
    'stone',
    'foam',
    'plaster',
    'composite',
    'other'
  ) NOT NULL,
  density_kg_m3 DECIMAL(10, 2),
  hardness_vickers INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;
-- TIPI DI MACCHINARI CNC
CREATE TABLE IF NOT EXISTS machine_types (
  machine_type_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL UNIQUE,
  axis TINYINT NOT NULL CHECK (axis IN (3, 4, 5)),
  capability JSON NOT NULL,
  -- COLONNA DINAMICA, CONVERTE IL CAMPO JSON IN UN INTERO
  max_rpm INT GENERATED ALWAYS AS (
    CAST(JSON_VALUE(capability, '$.max_rpm') AS UNSIGNED)
  ) STORED,
  FULLTEXT KEY ft_name (name)
) ENGINE = InnoDB;
-- MACCHINE FISICHE IN STABILIMENTO
CREATE TABLE IF NOT EXISTS machines (
  machine_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  serial_no VARCHAR(64) NOT NULL UNIQUE,
  machine_type_id BIGINT UNSIGNED NOT NULL,
  vendor VARCHAR(100) NOT NULL,
  model VARCHAR(100) NOT NULL,
  commissioning_date DATE NOT NULL,
  status ENUM(
    'idle',
    'setup',
    'running',
    'maintenance',
    'down'
  ) NOT NULL DEFAULT 'idle',
  plant_id BIGINT UNSIGNED NOT NULL,
  attributes JSON NULL,
  CONSTRAINT fk_machines_type FOREIGN KEY (machine_type_id) REFERENCES machine_types(machine_type_id),
  CONSTRAINT fk_machines_plant FOREIGN KEY (plant_id) REFERENCES plants(plant_id),
  INDEX idx_machines_type (machine_type_id),
  FULLTEXT KEY ft_vendor_model (vendor, model)
) ENGINE = InnoDB;
-- CLIENTI
CREATE TABLE IF NOT EXISTS customers (
  customer_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(160) NOT NULL,
  vat_number VARCHAR(32) UNIQUE,
  billing_address VARCHAR(255) NOT NULL,
  shipping_address VARCHAR(255) NOT NULL,
  contact_email VARCHAR(160),
  contact_phone VARCHAR(40),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FULLTEXT KEY ft_customer_name (name)
) ENGINE = InnoDB;
-- ORDINI DI VENDITA
CREATE TABLE IF NOT EXISTS sales_orders (
  order_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  customer_id BIGINT UNSIGNED NOT NULL,
  order_date DATE NOT NULL,
  due_date DATE NOT NULL,
  status ENUM(
    'planned',
    'in_progress',
    'completed',
    'canceled'
  ) NOT NULL DEFAULT 'planned',
  notes TEXT NULL,
  CONSTRAINT fk_so_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  INDEX idx_so_status (status),
  INDEX idx_so_dates (order_date, due_date)
) ENGINE = InnoDB;
-- CATALOGAZIONE PEZZI
CREATE TABLE IF NOT EXISTS parts_catalog (
  part_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  code VARCHAR(64) NOT NULL UNIQUE,
  description VARCHAR(255) NOT NULL,
  material_id BIGINT UNSIGNED NOT NULL,
  drawing JSON NULL,
  dimensions_mm JSON NULL,
  tolerance_um INT DEFAULT 50,
  surface_finish_ra_um DECIMAL(6, 3) DEFAULT 1.600,
  FULLTEXT KEY ft_part_desc (description),
  CONSTRAINT fk_pc_material FOREIGN KEY (material_id) REFERENCES materials(material_id)
) ENGINE = InnoDB;
-- RIGHE D'ORDINE
CREATE TABLE IF NOT EXISTS sales_order_items (
  order_item_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  order_id BIGINT UNSIGNED NOT NULL,
  part_id BIGINT UNSIGNED NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  unit_price DECIMAL(12, 2) NOT NULL,
  status ENUM(
    'queued',
    'scheduled',
    'in_work',
    'done',
    'scrapped'
  ) NOT NULL DEFAULT 'queued',
  CONSTRAINT fk_soi_order FOREIGN KEY (order_id) REFERENCES sales_orders(order_id),
  CONSTRAINT fk_soi_part FOREIGN KEY (part_id) REFERENCES parts_catalog(part_id),
  INDEX idx_soi_status (status)
) ENGINE = InnoDB;
-- ORDINI DI LAVORAZIONE SCHEDULATI SU UNA MACCHINA
CREATE TABLE IF NOT EXISTS work_orders (
  wo_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  order_item_id BIGINT UNSIGNED NOT NULL,
  machine_id BIGINT UNSIGNED NOT NULL,
  planned_start DATETIME NOT NULL,
  planned_end DATETIME NOT NULL,
  actual_start DATETIME NULL,
  actual_end DATETIME NULL,
  setup_minutes INT DEFAULT 0,
  cycle_time_sec INT DEFAULT 0,
  scrap_qty INT DEFAULT 0,
  state ENUM(
    'scheduled',
    'running',
    'paused',
    'completed',
    'canceled'
  ) NOT NULL DEFAULT 'scheduled',
  parameters JSON NULL,
  CONSTRAINT fk_wo_item FOREIGN KEY (order_item_id) REFERENCES sales_order_items(order_item_id),
  CONSTRAINT fk_wo_machine FOREIGN KEY (machine_id) REFERENCES machines(machine_id),
  INDEX idx_wo_machine_time (machine_id, planned_start),
  INDEX idx_wo_state (state)
) ENGINE = InnoDB;
-- UTENSILI DEL MACCHINARIO
CREATE TABLE IF NOT EXISTS tools (
  tool_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  code VARCHAR(64) NOT NULL UNIQUE,
  type ENUM(
    'end_mill',
    'ball_nose',
    'drill',
    'tap',
    'insert',
    'boring'
  ) NOT NULL,
  diameter_mm DECIMAL(6, 3) NULL,
  length_mm DECIMAL(6, 2) NULL,
  compatible_materials JSON NULL,
  FULLTEXT KEY ft_tool_code (code)
) ENGINE = InnoDB;
-- MONTAGGIO DEGLI UTENSILI SUL MACCHINARIO, IMPEDISCE DUE UTENSILI ATTIVI NELLA STESSA TASCA
CREATE TABLE IF NOT EXISTS machine_tool_loadouts (
  loadout_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  machine_id BIGINT UNSIGNED NOT NULL,
  tool_id BIGINT UNSIGNED NOT NULL,
  pocket_no INT NOT NULL,
  mounted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  removed_at DATETIME NULL,
  CONSTRAINT fk_load_machine FOREIGN KEY (machine_id) REFERENCES machines(machine_id),
  CONSTRAINT fk_load_tool FOREIGN KEY (tool_id) REFERENCES tools(tool_id),
  UNIQUE KEY uk_machine_pocket_active (machine_id, pocket_no, removed_at)
) ENGINE = InnoDB;
-- TELEMETRIA MACCHINE
CREATE TABLE IF NOT EXISTS machine_telemetry (
  telemetry_id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  machine_id BIGINT UNSIGNED NOT NULL,
  ts DATETIME NOT NULL,
  spindle_rpm INT,
  feed_mm_min INT,
  load_pct TINYINT,
  vibration_mm_s DECIMAL(6, 3),
  temperature_c DECIMAL(5, 2),
  state ENUM('idle', 'setup', 'running', 'alarm') NOT NULL,
  extra JSON NULL,
  CONSTRAINT fk_tel_machine FOREIGN KEY (machine_id) REFERENCES machines(machine_id),
  INDEX idx_tel_machine_ts (machine_id, ts),
  INDEX idx_tel_state_ts (state, ts)
) ENGINE = InnoDB;
-- ESEMPIO DI KPI GIORNALIERI PER MACCHINA / STABILIMENTO
CREATE TABLE IF NOT EXISTS kpi_daily_summary (
  day DATE NOT NULL,
  plant_id BIGINT UNSIGNED NOT NULL,
  machine_id BIGINT UNSIGNED NOT NULL,
  produced_qty INT NOT NULL,
  scrap_qty INT NOT NULL,
  runtime_min INT NOT NULL,
  PRIMARY KEY (day, plant_id, machine_id)
) ENGINE = InnoDB;
-- ARCHIVIO ALLARMI
CREATE TABLE IF NOT EXISTS alarm_messages_archive (
  alarm_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  machine_id BIGINT UNSIGNED NOT NULL,
  ts DATETIME NOT NULL,
  severity ENUM('info', 'warning', 'error', 'fatal') NOT NULL,
  code VARCHAR(64),
  message TEXT NOT NULL,
  context JSON NULL,
  FULLTEXT KEY ft_message (message)
) ENGINE = InnoDB;
-- PRODUZIONE GIORNALIERA, KPI FRAMENTIZZATO PER DELLE ANALISI APPROFONDITE
CREATE TABLE IF NOT EXISTS prod_part_daily (
  day DATE NOT NULL,
  plant_id BIGINT UNSIGNED NOT NULL,
  machine_id BIGINT UNSIGNED NOT NULL,
  part_id BIGINT UNSIGNED NOT NULL,
  produced_qty INT NOT NULL,
  scrap_qty INT NOT NULL,
  runtime_min INT NOT NULL,
  wo_count INT NOT NULL,
  PRIMARY KEY (day, plant_id, machine_id, part_id),
  KEY idx_day (day),
  KEY idx_machine_day (machine_id, day),
  KEY idx_part_day (part_id, day)
) ENGINE = InnoDB;
-- TABELLA TEMPORANEA IN MEMORIA PER ORDINI RECENTI, DIMOSTRAZIONE DEGLI ORDINI IN RAM
CREATE TABLE IF NOT EXISTS tmp_recent_orders (
  order_id BIGINT UNSIGNED PRIMARY KEY,
  customer_id BIGINT UNSIGNED,
  created DATETIME,
  INDEX idx_customer USING HASH (customer_id)
) ENGINE = MEMORY;
-- VISTE
-- "LAVAGNA DEI LAVORI APERTI"
CREATE OR REPLACE VIEW v_open_work AS
SELECT wo.wo_id,
  so.order_id,
  soi.order_item_id,
  m.serial_no,
  mt.name AS machine_type,
  soi.status AS item_status,
  wo.state,
  wo.planned_start,
  wo.planned_end
FROM work_orders wo
  JOIN sales_order_items soi ON soi.order_item_id = wo.order_item_id
  JOIN sales_orders so ON so.order_id = soi.order_id
  JOIN machines m ON m.machine_id = wo.machine_id
  JOIN machine_types mt ON mt.machine_type_id = m.machine_type_id
WHERE wo.state IN ('scheduled', 'running');
-- MINUTI DI CORSA PER MACCHINA, SOMMANDO I LAVORI COMPLETATI
CREATE OR REPLACE VIEW v_machine_utilization AS
SELECT m.machine_id,
  m.serial_no,
  SUM(
    TIMESTAMPDIFF(MINUTE, wo.actual_start, wo.actual_end)
  ) AS minutes_run
FROM machines m
  LEFT JOIN work_orders wo ON wo.machine_id = m.machine_id
  AND wo.state = 'completed'
GROUP BY m.machine_id,
  m.serial_no;
-- FUNZIONI
-- CALCOLA L'ORARIO DI FINE PIANIFICATO DI UN LAVORO NEL MACCHINARIO
DROP FUNCTION IF EXISTS fn_estimated_end;
CREATE FUNCTION fn_estimated_end(
  start_dt DATETIME,
  setup_min INT,
  cycle_sec INT,
  qty INT
) RETURNS DATETIME DETERMINISTIC RETURN DATE_ADD(
  start_dt,
  INTERVAL (setup_min * 60 + cycle_sec * qty) SECOND
);
-- INSERISCE UNA RIGA IN work_orders PER PIANIFICARE UNA LAVORAZIONE, CALCOLANDO DA SOLA IL planned_end CON LA FUNZIONE SOPRA
DROP PROCEDURE IF EXISTS sp_schedule_work_order_simple;
CREATE PROCEDURE sp_schedule_work_order_simple(
  IN p_order_item_id BIGINT UNSIGNED,
  IN p_machine_id BIGINT UNSIGNED,
  IN p_start DATETIME,
  IN p_setup_min INT,
  IN p_cycle_sec INT,
  IN p_qty INT
)
INSERT INTO work_orders (
    order_item_id,
    machine_id,
    planned_start,
    planned_end,
    setup_minutes,
    cycle_time_sec,
    state
  )
VALUES (
    p_order_item_id,
    p_machine_id,
    p_start,
    fn_estimated_end(p_start, p_setup_min, p_cycle_sec, p_qty),
    p_setup_min,
    p_cycle_sec,
    'scheduled'
  );
-- SE UNA RIGA É IN queued o in_work, LA PORTA A scheduled. IN CASI DI GUASTO MACCHINA, PROBLEMI DI QUALITÁ, MANCANZA DI QUALITÁ ...
DROP PROCEDURE IF EXISTS sp_update_item_status;
CREATE PROCEDURE sp_update_item_status(IN p_order_item_id BIGINT UNSIGNED)
UPDATE sales_order_items
SET status = 'scheduled'
WHERE order_item_id = p_order_item_id
  AND status IN ('queued', 'in_work');
-- TRIGGER
-- AGGIORNA KPI GIORNALIERI DOPO CHE UN ORDINE É STATO COMPLETATO
DROP TRIGGER IF EXISTS trg_wo_after_update;
CREATE TRIGGER trg_wo_after_update
AFTER
UPDATE ON work_orders FOR EACH ROW
INSERT INTO kpi_daily_summary(
    day,
    plant_id,
    machine_id,
    produced_qty,
    scrap_qty,
    runtime_min
  )
SELECT DATE(NEW.actual_end),
  m.plant_id,
  NEW.machine_id,
  (
    SELECT quantity
    FROM sales_order_items soi
    WHERE soi.order_item_id = NEW.order_item_id
  ),
  NEW.scrap_qty,
  TIMESTAMPDIFF(MINUTE, NEW.actual_start, NEW.actual_end)
FROM machines m
WHERE m.machine_id = NEW.machine_id
  AND NEW.state = 'completed'
  AND (
    OLD.state IS NULL
    OR OLD.state <> 'completed'
  ) ON DUPLICATE KEY
UPDATE produced_qty = produced_qty +
VALUES(produced_qty),
  scrap_qty = scrap_qty +
VALUES(scrap_qty),
  runtime_min = runtime_min +
VALUES(runtime_min);