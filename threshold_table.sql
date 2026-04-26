USE machine_monitoring;

CREATE TABLE IF NOT EXISTS sensor_threshold (
    threshold_id  INT          NOT NULL AUTO_INCREMENT,
    machine_id    INT          NOT NULL,
    sensor_name   VARCHAR(50)  NOT NULL,
    warn_value    DECIMAL(8,2) NOT NULL COMMENT 'ค่าเตือน',
    critical_value DECIMAL(8,2) NOT NULL COMMENT 'ค่าวิกฤต',
    unit          VARCHAR(20)  NOT NULL,
    updated_by    VARCHAR(50)  DEFAULT NULL,
    updated_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (threshold_id),
    UNIQUE KEY uk_machine_sensor (machine_id, sensor_name),
    CONSTRAINT fk_threshold_machine FOREIGN KEY (machine_id) REFERENCES machine(machine_id)
) ENGINE=InnoDB;

-- ค่า default สำหรับทุกเครื่อง (machine_id 1,2,3)
INSERT INTO sensor_threshold (machine_id, sensor_name, warn_value, critical_value, unit) VALUES
(1, 'vibration',   3.5,  5.0,  'mm/s'),
(1, 'temperature', 75.0, 85.0, '°C'),
(1, 'current_amp', 35.0, 50.0, 'A'),
(1, 'pressure',    9.0,  11.0, 'bar'),
(1, 'oil_level',   30.0, 15.0, '%'),
(2, 'vibration',   3.5,  5.0,  'mm/s'),
(2, 'temperature', 75.0, 85.0, '°C'),
(2, 'current_amp', 35.0, 50.0, 'A'),
(2, 'pressure',    9.0,  11.0, 'bar'),
(2, 'oil_level',   30.0, 15.0, '%'),
(3, 'vibration',   3.5,  5.0,  'mm/s'),
(3, 'temperature', 75.0, 85.0, '°C'),
(3, 'current_amp', 35.0, 50.0, 'A'),
(3, 'pressure',    9.0,  11.0, 'bar'),
(3, 'oil_level',   30.0, 15.0, '%');
