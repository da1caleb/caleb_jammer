-- SQL Table for Caleb's Gun Jamming Script
CREATE TABLE IF NOT EXISTS weapon_conditions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    identifier VARCHAR(50) NOT NULL,
    weapon VARCHAR(100) NOT NULL,
    condition_value FLOAT NOT NULL DEFAULT 1.0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY unique_weapon (identifier, weapon)
);
