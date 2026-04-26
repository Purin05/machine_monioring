USE machine_monitoring;

CREATE TABLE IF NOT EXISTS admin (
    admin_id    INT          NOT NULL AUTO_INCREMENT,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL COMMENT 'hashed with password_hash()',
    full_name   VARCHAR(100) NOT NULL,
    role        ENUM('superadmin','admin','viewer') NOT NULL DEFAULT 'admin',
    last_login  TIMESTAMP    NULL DEFAULT NULL,
    created_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (admin_id)
) ENGINE=InnoDB;

-- password สำหรับทุกคนคือ Admin@1234 (hash ด้วย bcrypt)
INSERT INTO admin (username, password, full_name, role) VALUES
('superadmin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'ผู้ดูแลระบบหลัก', 'superadmin'),
('admin1',     '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'สมชาย ใจดี',      'admin'),
('admin2',     '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'สมหญิง รักงาน',   'admin');
