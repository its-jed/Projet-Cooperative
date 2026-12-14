USE livraison_moto;

START TRANSACTION;

-- ============================================================
-- 1. MOTORCYCLES
-- ============================================================

INSERT INTO motorcycle (id, registration) VALUES
(1, '1234 TAA'),
(2, '2345 TAA'),
(3, '3456 TAA'),
(4, '4567 TAA'),
(5, '5678 TAA');


-- ============================================================
-- 2. DRIVERS
-- ============================================================

INSERT INTO drivers (id, first_name, last_name) VALUES
(1, 'Jean', 'Rakoto'),
(2, 'Paul', 'Rabe'),
(3, 'Michel', 'Andria'),
(4, 'David', 'Rasoa'),
(5, 'Patrick', 'Randria'),
(6, 'Eric', 'Razanaka');


-- ============================================================
-- 3. DEPOTS
-- ============================================================

INSERT INTO depot (id, name) VALUES
(1, 'Depot Ankorondrano'),
(2, 'Depot Andraharo'),
(3, 'Depot Anosizato');


-- ============================================================
-- 4. DELIVERY ZONES
-- ============================================================

INSERT INTO delivery_zone (id, name) VALUES
(1, 'Ivandry'),
(2, 'Analamahitsy'),
(3, 'Ambohibao'),
(4, 'Itaosy');


-- ============================================================
-- 5. DISTANCES
-- Complete journey: depot -> zone -> depot
-- Distances are expressed in kilometers.
-- ============================================================

INSERT INTO depot_zone_distance
(id, depot_id, zone_id, distance_km) VALUES

-- Depot Ankorondrano
(1, 1, 1, 12.50),
(2, 1, 2, 15.00),
(3, 1, 3, 28.00),
(4, 1, 4, 32.00),

-- Depot Andraharo
(5, 2, 1, 18.00),
(6, 2, 2, 14.00),
(7, 2, 3, 22.00),
(8, 2, 4, 35.00),

-- Depot Anosizato
(9, 3, 1, 30.00),
(10, 3, 2, 27.00),
(11, 3, 3, 20.00),
(12, 3, 4, 16.00);


-- ============================================================
-- 6. DELIVERY TOURS
-- Revenue and fuel costs are in Ariary (MGA).
-- ============================================================

INSERT INTO delivery_tour
(id, start_datetime, end_datetime, revenue, fuel_cost,
 motorcycle_id, driver_id, depot_zone_distance_id)
VALUES

-- October 8, 2026
(1, '2026-10-08 08:00:00', '2026-10-08 09:30:00',
 45000, 7000, 1, 1, 1),

(2, '2026-10-08 10:00:00', '2026-10-08 11:30:00',
 35000, 6000, 1, 1, 5),

(3, '2026-10-08 08:30:00', '2026-10-08 10:00:00',
 52000, 9000, 2, 2, 2),

-- October 9, 2026
(4, '2026-10-09 08:00:00', '2026-10-09 09:45:00',
 40000, 7500, 1, 3, 3),

(5, '2026-10-09 09:00:00', '2026-10-09 11:00:00',
 60000, 11000, 3, 4, 7),

-- November 3, 2026
(6, '2026-11-03 08:00:00', '2026-11-03 09:30:00',
 55000, 9500, 1, 1, 4),

(7, '2026-11-03 10:00:00', '2026-11-03 11:30:00',
 42000, 8000, 1, 1, 8),

(8, '2026-11-03 08:30:00', '2026-11-03 10:00:00',
 50000, 9000, 2, 2, 2),

(9, '2026-11-03 09:00:00', '2026-11-03 11:00:00',
 65000, 12000, 4, 5, 10),

-- November 4, 2026
(10, '2026-11-04 08:00:00', '2026-11-04 09:30:00',
 48000, 8500, 1, 3, 1),

(11, '2026-11-04 09:00:00', '2026-11-04 10:30:00',
 44000, 8000, 2, 2, 6),

(12, '2026-11-04 08:30:00', '2026-11-04 10:30:00',
 70000, 13000, 5, 6, 12),

-- November 18, 2026
(13, '2026-11-18 08:00:00', '2026-11-18 10:00:00',
 60000, 11000, 3, 4, 7),

-- December 2, 2026
(14, '2026-12-02 08:00:00', '2026-12-02 09:30:00',
 50000, 9000, 1, 1, 5),

(15, '2026-12-02 09:00:00', '2026-12-02 10:30:00',
 53000, 9500, 2, 2, 2),

(16, '2026-12-02 08:30:00', '2026-12-02 10:30:00',
 75000, 14000, 4, 5, 11),

(17, '2026-12-02 09:00:00', '2026-12-02 11:00:00',
 62000, 12000, 5, 6, 9);


-- ============================================================
-- 7. MOTORCYCLE BREAKDOWNS
-- One breakdown spans November and December.
-- ============================================================

INSERT INTO motorcycle_breakdown
(id, motorcycle_id, start_date, end_date) VALUES

-- Motorcycle 2: short breakdown in October
(1, 2, '2026-10-10', '2026-10-12'),

-- Motorcycle 3: breakdown spanning two months
(2, 3, '2026-11-20', '2026-12-04'),

-- Motorcycle 5: currently broken down
(3, 5, '2026-12-10', NULL);


-- ============================================================
-- 8. SALARY PERCENTAGE HISTORY
-- Rates are percentages, not decimal multipliers.
-- ============================================================

INSERT INTO salary_rate_history
(id, rate_below_min, rate_at_or_above_min,
 effective_from, effective_to)
VALUES

-- Original rates: 8% and 25%
(1, 8.00, 25.00, '2026-01-01', '2026-11-30'),

-- New rates starting December
(2, 10.00, 30.00, '2026-12-01', NULL);


-- ============================================================
-- 9. MINIMUM PAYMENT HISTORY PER MOTORCYCLE
-- ============================================================

INSERT INTO motorcycle_minimum_history
(id, motorcycle_id, minimum_amount, effective_from, effective_to)
VALUES

-- Motorcycle 1
(1, 1, 100000, '2026-01-01', '2026-11-30'),
(2, 1, 120000, '2026-12-01', NULL),

-- Motorcycle 2
(3, 2, 100000, '2026-01-01', NULL),

-- Motorcycle 3
(4, 3, 110000, '2026-01-01', NULL),

-- Motorcycle 4
(5, 4, 120000, '2026-01-01', NULL),

-- Motorcycle 5
(6, 5, 90000, '2026-01-01', NULL);


COMMIT;