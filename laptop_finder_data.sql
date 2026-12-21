-- Real spec data, no prices. Run this AFTER laptop_finder_v2.sql.
-- Every row below was checked against a published spec source (links in the comments).
-- benchmark_score is NULL on purpose: pick ONE benchmark site and fill all CPUs from it.

USE laptop_finder;

-- Battery capacity needs one decimal (52.6 Wh), so change the column type first.
ALTER TABLE laptop MODIFY battery_wh DECIMAL(4,1);

-- generation_rank = launch year of the chip (a number that works across brands).
-- base_ghz / boost_ghz: Intel base = performance-core base clock, boost = max turbo.
INSERT INTO cpu (brand, family, model, generation_label, generation_rank, cores, base_ghz, boost_ghz, power_class, benchmark_score) VALUES
-- Intel ARK: https://www.intel.com/content/www/us/en/products/sku/232153.html (10 cores: 2 performance + 8 efficient)
('Intel', 'Core i5', '1335U', '13th gen', 2023, 10, 1.3, 4.6, 'U', NULL),
-- Zen 3 design, sold under the 7000 name. Sources: techpowerup.com/cpu-specs/ryzen-5-7530u.c3036 and notebookcheck.net
('AMD', 'Ryzen 5', '7530U', 'Ryzen 7000 series (Zen 3)', 2023, 6, 2.0, 4.5, 'U', NULL),
-- Apple does not publish a base clock, so it is left empty. 3.5 GHz is the performance-core maximum (notebookcheck.net)
('Apple', 'Apple M', 'M2', 'M2', 2022, 8, NULL, 3.5, NULL, NULL);

-- Base configuration of the 13-inch MacBook Air with M2 (memory is part of the chip, not upgradable).
-- Sources: https://support.apple.com/en-ug/111867 and https://apple.com/ae/macbook-air/specs
INSERT INTO laptop (brand, model, part_number, cpu_id, ram_gb, ram_type, ram_upgradable, ssd_gb, ssd_type, gpu, display_inches, resolution, battery_wh, weight_kg, image_url, source_url)
SELECT 'Apple', 'MacBook Air 13-inch (M2, 2022)', NULL, id, 8, 'Unified', FALSE, 256, NULL,
       'Integrated 8-core GPU', 13.6, '2560x1664', 52.6, 1.24, NULL,
       'https://support.apple.com/en-ug/111867'
FROM cpu WHERE brand = 'Apple' AND model = 'M2';
