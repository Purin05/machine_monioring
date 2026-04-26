-- =============================================
-- Machine Monitoring System — Database Schema
-- =============================================

CREATE DATABASE IF NOT EXISTS machine_monitoring
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE machine_monitoring;

-- ---- MACHINE ----
CREATE TABLE IF NOT EXISTS machine (
    machine_id   CHAR(36)        NOT NULL DEFAULT (UUID()),
    machine_code VARCHAR(30)     NOT NULL UNIQUE,
    name         VARCHAR(100)    NOT NULL,
    model        VARCHAR(100)    NOT NULL,
    location     VARCHAR(100)    NOT NULL,
    department   VARCHAR(100)    NOT NULL,
    installed_at DATE            NOT NULL,
    created_at   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (machine_id)
) ENGINE=InnoDB;

-- ---- MACHINE_STATUS ----
CREATE TABLE IF NOT EXISTS machine_status (
    status_id    CHAR(36)        NOT NULL DEFAULT (UUID()),
    machine_id   CHAR(36)        NOT NULL,
    status       ENUM('Running','Idle','Stopped','Breakdown') NOT NULL,
    recorded_at  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    note         VARCHAR(255)    DEFAULT NULL,
    PRIMARY KEY (status_id),
    KEY idx_machine_recorded (machine_id, recorded_at),
    CONSTRAINT fk_status_machine FOREIGN KEY (machine_id) REFERENCES machine(machine_id)
) ENGINE=InnoDB;

-- ---- SENSOR_READING ----
CREATE TABLE IF NOT EXISTS sensor_reading (
    reading_id   CHAR(36)        NOT NULL DEFAULT (UUID()),
    machine_id   CHAR(36)        NOT NULL,
    vibration    DECIMAL(6,2)    DEFAULT NULL COMMENT 'mm/s',
    temperature  DECIMAL(6,2)    DEFAULT NULL COMMENT '°C',
    current_amp  DECIMAL(6,2)    DEFAULT NULL COMMENT 'A',
    pressure     DECIMAL(6,2)    DEFAULT NULL COMMENT 'bar',
    oil_level    DECIMAL(5,2)    DEFAULT NULL COMMENT '%',
    recorded_at  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (reading_id),
    KEY idx_sensor_machine_time (machine_id, recorded_at),
    CONSTRAINT fk_sensor_machine FOREIGN KEY (machine_id) REFERENCES machine(machine_id)
) ENGINE=InnoDB;

-- ---- ALERT_LOG ----
CREATE TABLE IF NOT EXISTS alert_log (
    alert_id     CHAR(36)        NOT NULL DEFAULT (UUID()),
    machine_id   CHAR(36)        NOT NULL,
    alert_type   VARCHAR(100)    NOT NULL,
    severity     ENUM('LOW','MEDIUM','HIGH','CRITICAL') NOT NULL,
    message      VARCHAR(500)    NOT NULL,
    is_resolved  TINYINT(1)      NOT NULL DEFAULT 0,
    triggered_at TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at  TIMESTAMP       NULL DEFAULT NULL,
    PRIMARY KEY (alert_id),
    KEY idx_alert_machine_time (machine_id, triggered_at),
    CONSTRAINT fk_alert_machine FOREIGN KEY (machine_id) REFERENCES machine(machine_id)
) ENGINE=InnoDB;

-- =============================================
-- SEED DATA
-- =============================================

INSERT INTO machine (machine_id, machine_code, name, model, location, department, installed_at) VALUES
('a1b2c3d4-0000-0000-0000-000000000001', 'MCH-CNC-001', 'เครื่อง CNC ตัดโลหะ',   'Fanuc Series 0i',   'อาคาร A ชั้น 1', 'ฝ่ายผลิต',         '2021-03-15'),
('e5f6g7h8-0000-0000-0000-000000000002', 'MCH-CMP-002', 'คอมเพรสเซอร์อากาศ',    'Atlas Copco GA55', 'อาคาร B ชั้น G',  'ฝ่ายสาธารณูปโภค',  '2020-07-01');

INSERT INTO machine_status (machine_id, status, recorded_at, note) VALUES
('a1b2c3d4-0000-0000-0000-000000000001', 'Running', '2025-04-20 08:03:12', 'เดินเครื่องปกติ'),
('a1b2c3d4-0000-0000-0000-000000000001', 'Idle',    '2025-04-19 18:00:00', 'รอวัตถุดิบ'),
('e5f6g7h8-0000-0000-0000-000000000002', 'Stopped', '2025-04-20 07:45:00', 'หยุดซ่อมบำรุงประจำเดือน'),
('e5f6g7h8-0000-0000-0000-000000000002', 'Breakdown','2025-04-17 22:03:41','Motor overheating');

INSERT INTO sensor_reading (machine_id, vibration, temperature, current_amp, pressure, oil_level, recorded_at) VALUES
('a1b2c3d4-0000-0000-0000-000000000001', 2.40, 72.30, 18.50, 6.20, 85.00, '2025-04-20 08:00:00'),
('a1b2c3d4-0000-0000-0000-000000000001', 3.80, 78.10, 19.20, 6.10, 84.00, '2025-04-19 14:20:00'),
('a1b2c3d4-0000-0000-0000-000000000001', 1.90, 68.50, 17.80, 6.30, 86.00, '2025-04-18 09:00:00'),
('e5f6g7h8-0000-0000-0000-000000000002', 1.10, 35.00,  0.00, 0.00, 62.00, '2025-04-20 07:40:00'),
('e5f6g7h8-0000-0000-0000-000000000002', 2.30, 88.50, 42.00, 7.80, 65.00, '2025-04-17 21:50:00'),
('e5f6g7h8-0000-0000-0000-000000000002', 1.60, 52.00, 38.50, 7.50, 68.00, '2025-04-17 10:00:00');

INSERT INTO alert_log (machine_id, alert_type, severity, message, is_resolved, triggered_at, resolved_at) VALUES
('a1b2c3d4-0000-0000-0000-000000000001', 'Vibration High Warning', 'HIGH',     'ค่าการสั่นสะเทือนสูงเกิน 3.5 mm/s',    1, '2025-04-19 14:22:05', '2025-04-19 15:10:00'),
('a1b2c3d4-0000-0000-0000-000000000001', 'Temperature Warning',    'MEDIUM',   'อุณหภูมิเกิน 75°C',                     1, '2025-04-18 09:10:33', '2025-04-18 09:45:00'),
('e5f6g7h8-0000-0000-0000-000000000002', 'Oil Level Low',          'LOW',      'ระดับน้ำมันต่ำกว่า 65%',                 0, '2025-04-20 07:45:00', NULL),
('e5f6g7h8-0000-0000-0000-000000000002', 'Breakdown Detected',     'CRITICAL', 'Motor temperature สูงมาก ระบบหยุดทำงาน', 1, '2025-04-17 22:03:41', '2025-04-18 08:30:00');
