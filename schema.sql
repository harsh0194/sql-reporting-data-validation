DROP DATABASE IF EXISTS cmms_demo;
CREATE DATABASE cmms_demo;
USE cmms_demo;

CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL,
  role ENUM('tech','manager','requester') NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_users_email (email)
);

CREATE TABLE assets (
  asset_id INT AUTO_INCREMENT PRIMARY KEY,
  asset_tag VARCHAR(30) NOT NULL,
  asset_name VARCHAR(120) NOT NULL,
  location VARCHAR(120) NOT NULL,
  status ENUM('active','maintenance','retired') NOT NULL DEFAULT 'active',
  installed_on DATE NULL,
  UNIQUE KEY uq_assets_tag (asset_tag)
);

CREATE TABLE work_orders (
  wo_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  description TEXT NULL,
  asset_id INT NOT NULL,
  requester_id INT NOT NULL,
  assigned_to INT NULL,
  status ENUM('open','in_progress','resolved','closed') NOT NULL DEFAULT 'open',
  priority ENUM('low','medium','high','critical') NOT NULL DEFAULT 'medium',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  due_at DATETIME NULL,
  resolved_at DATETIME NULL,

  CONSTRAINT fk_wo_asset FOREIGN KEY (asset_id) REFERENCES assets(asset_id),
  CONSTRAINT fk_wo_requester FOREIGN KEY (requester_id) REFERENCES users(user_id),
  CONSTRAINT fk_wo_assigned FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);
