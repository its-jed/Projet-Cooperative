-- ============================================================
-- Motorcycle delivery cooperative
-- MySQL / MariaDB database schema
-- Engine: InnoDB
-- Character set: utf8mb4
-- ============================================================

CREATE DATABASE IF NOT EXISTS livraison_moto;

USE livraison_moto;

-- 1. Reference tables

CREATE TABLE IF NOT EXISTS motorcycle (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    registration VARCHAR(30) NOT NULL
) ;

CREATE TABLE IF NOT EXISTS drivers (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name  VARCHAR(100) NOT NULL
) ;

CREATE TABLE IF NOT EXISTS depot (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    name    VARCHAR(120) NOT NULL
) ;

CREATE TABLE IF NOT EXISTS delivery_zone (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(120) NOT NULL
) ;

-- Distance is for the complete journey: depot -> zone -> depot.
CREATE TABLE IF NOT EXISTS depot_zone_distance (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    depot_id    INT NOT NULL,
    zone_id     INT NOT NULL,
    distance_km DECIMAL(8,2) NOT NULL,

    CREATE TABLE IF NOT EXISTS depot_zone_distance (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    depot_id    INT NOT NULL,
    zone_id     INT NOT NULL,
    distance_km DECIMAL(8,2) NOT NULL,

    UNIQUE (depot_id, zone_id),

    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (zone_id) REFERENCES delivery_zone(id)
);

    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (zone_id) REFERENCES delivery_zone(id)
) ;

-- 2. Delivery tours
-- Each tour has one assigned motorcycle and one driver.
CREATE TABLE IF NOT EXISTS delivery_tour (
    id                       BIGINT AUTO_INCREMENT PRIMARY KEY,
    start_datetime           DATETIME NOT NULL,
    end_datetime             DATETIME NOT NULL,
    revenue                  DECIMAL(12,2) NOT NULL DEFAULT 0,
    fuel_cost                DECIMAL(12,2) NOT NULL DEFAULT 0,
    motorcycle_id            INT NOT NULL,
    driver_id                INT NOT NULL,
    depot_zone_distance_id   INT NOT NULL,

    FOREIGN KEY (motorcycle_id) REFERENCES motorcycle(id),
    FOREIGN KEY (driver_id) REFERENCES drivers(id),
    FOREIGN KEY (depot_zone_distance_id) REFERENCES depot_zone_distance(id)

) ;

-- 3. Motorcycle breakdown periods
-- end_date can be NULL when the motorcycle is still broken down.
CREATE TABLE IF NOT EXISTS motorcycle_breakdown (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    motorcycle_id INT NOT NULL,
    start_date    DATE NOT NULL,
    end_date      DATE NULL,

    FOREIGN KEY (motorcycle_id) REFERENCES motorcycle(id)
) ;

-- 4. Salary percentage history
-- Percentages are stored as 25.00 for 25%, and 8.00 for 8%.
CREATE TABLE IF NOT EXISTS salary_rate_history (
    id                       INT AUTO_INCREMENT PRIMARY KEY,
    rate_below_min           DECIMAL(5,2) NOT NULL,
    rate_at_or_above_min     DECIMAL(5,2) NOT NULL,
    effective_from           DATE NOT NULL,
    effective_to             DATE NULL

) ;

-- The minimum payment can be different for each motorcycle.
CREATE TABLE IF NOT EXISTS motorcycle_minimum_history (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    motorcycle_id  INT NOT NULL,
    minimum_amount DECIMAL(12,2) NOT NULL,
    effective_from DATE NOT NULL,
    effective_to   DATE NULL,

    FOREIGN KEY (motorcycle_id) REFERENCES motorcycle(id)
) ;

-- 6. Views for the assignment's SQL reports

CREATE OR REPLACE VIEW v_tour_profit AS
SELECT
    t.id AS tour_id,
    DATE(t.start_datetime) AS work_date,
    t.motorcycle_id,
    t.driver_id,
    dz.depot_id,
    dz.zone_id,
    dz.distance_km,
    t.revenue,
    t.fuel_cost,
    (t.revenue - t.fuel_cost) AS profit
FROM delivery_tour AS t
JOIN depot_zone_distance AS dz
    ON dz.id = t.depot_zone_distance_id;

CREATE OR REPLACE VIEW v_daily_motorcycle_driver AS
SELECT
    DATE(t.start_datetime) AS work_date,
    t.motorcycle_id,
    t.driver_id,
    SUM(dz.distance_km) AS kilometers,
    SUM(t.revenue) AS total_revenue,
    SUM(t.fuel_cost) AS total_fuel_cost,
    SUM(t.revenue - t.fuel_cost) AS total_profit
FROM delivery_tour AS t
JOIN depot_zone_distance AS dz
    ON dz.id = t.depot_zone_distance_id
GROUP BY
    DATE(t.start_datetime),
    t.motorcycle_id,
    t.driver_id;
