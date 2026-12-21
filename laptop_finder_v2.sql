-- Laptop finder database, lean version (MySQL 8.0.16 or newer)
-- If you already ran an earlier version, run this line first (it deletes everything):
-- DROP DATABASE laptop_finder;

CREATE DATABASE IF NOT EXISTS laptop_finder CHARACTER SET utf8mb4;
USE laptop_finder;

-- 1. CPUs: enter each chip once, laptops point to it
CREATE TABLE cpu (
  id INT AUTO_INCREMENT PRIMARY KEY,
  brand VARCHAR(30) NOT NULL,            -- Intel, AMD, Apple
  family VARCHAR(30) NOT NULL,           -- Core i5, Ryzen 5
  model VARCHAR(40) NOT NULL,
  generation_label VARCHAR(30),          -- text for display, e.g. 13th gen
  generation_rank INT,                   -- your own number, newer = higher
  cores INT,
  base_ghz DECIMAL(3,1),
  boost_ghz DECIMAL(3,1),
  power_class VARCHAR(10),               -- U, P, H, HX
  benchmark_score INT                    -- from one public benchmark site
);

-- 2. Laptops: specs only, no prices
CREATE TABLE laptop (
  id INT AUTO_INCREMENT PRIMARY KEY,
  brand VARCHAR(30) NOT NULL,
  model VARCHAR(60) NOT NULL,
  part_number VARCHAR(40) UNIQUE,        -- used to match offers
  cpu_id INT NOT NULL,
  ram_gb INT NOT NULL,
  ram_type VARCHAR(10),                  -- DDR4, DDR5
  ram_upgradable BOOLEAN,
  ssd_gb INT NOT NULL,
  ssd_type VARCHAR(10),                  -- NVMe, SATA
  gpu VARCHAR(60),
  display_inches DECIMAL(3,1),
  resolution VARCHAR(15),
  battery_wh INT,
  weight_kg DECIMAL(3,2),
  image_url VARCHAR(255),
  source_url VARCHAR(255),               -- where you got the specs
  FOREIGN KEY (cpu_id) REFERENCES cpu(id)
);

-- 3. Vendors: the shops
CREATE TABLE vendor (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(60) NOT NULL,
  area VARCHAR(60),
  phone VARCHAR(30)
);

-- 4. Offers: one row per laptop per shop
CREATE TABLE offer (
  id INT AUTO_INCREMENT PRIMARY KEY,
  laptop_id INT NOT NULL,
  vendor_id INT NOT NULL,
  price_tzs INT NOT NULL,
  item_condition ENUM('new','used','refurbished') NOT NULL,
  warranty_months INT DEFAULT 0,
  in_stock BOOLEAN DEFAULT TRUE,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (laptop_id) REFERENCES laptop(id),
  FOREIGN KEY (vendor_id) REFERENCES vendor(id)
);

-- 5. Cheapest in-stock offer per laptop, ignoring offers older than 14 days
CREATE VIEW laptop_best_offer AS
SELECT l.id AS laptop_id,
       MIN(o.price_tzs) AS best_price_tzs,
       COUNT(*) AS offer_count
FROM laptop l
JOIN offer o ON o.laptop_id = l.id
WHERE o.in_stock = TRUE
  AND o.updated_at >= NOW() - INTERVAL 14 DAY
GROUP BY l.id;
