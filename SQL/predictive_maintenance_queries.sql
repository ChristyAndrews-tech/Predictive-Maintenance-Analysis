CREATE DATABASE predictive_maintenance;
USE predictive_maintenance;
SHOW TABLES;
SELECT COUNT(*) 
FROM ai4i_2020;
DESCRIBE ai4i_2020;
SELECT *
FROM ai4i_2020
LIMIT 10;
ALTER TABLE ai4i_2020
RENAME COLUMN `ï»¿UDI` TO UDI;
DESCRIBE ai4i_2020;
SELECT * FROM ai4i_2020 LIMIT 10;

SELECT
    COUNT(*) AS total_rows,
    SUM(`UDI` IS NULL) AS missing_udi,
    SUM(`Product ID` IS NULL) AS missing_product_id,
    SUM(`Type` IS NULL) AS missing_type,
    SUM(`Air temperature [K]` IS NULL) AS missing_air_temp,
    SUM(`Process temperature [K]` IS NULL) AS missing_process_temp,
    SUM(`Rotational speed [rpm]` IS NULL) AS missing_rpm,
    SUM(`Torque [Nm]` IS NULL) AS missing_torque,
    SUM(`Tool wear [min]` IS NULL) AS missing_tool_wear,
    SUM(`Machine failure` IS NULL) AS missing_failure
FROM ai4i_2020;

SELECT DISTINCT `Type` FROM ai4i_2020;
SELECT `Type`, COUNT(*) AS machine_count
FROM ai4i_2020 GROUP BY `Type`
ORDER BY machine_count DESC;
SELECT DISTINCT `Machine failure`
FROM ai4i_2020;

SELECT `Machine failure`, COUNT(*) AS record_count
FROM ai4i_2020
GROUP BY `Machine failure`;

SELECT COUNT(*) AS total_rows, COUNT(DISTINCT UDI) AS unique_udi
FROM ai4i_2020;

SELECT DISTINCT TWF, HDF, PWF, OSF, RNF
FROM ai4i_2020;

SELECT
    MIN(`Air temperature [K]`) AS min_air_temp,
    MAX(`Air temperature [K]`) AS max_air_temp,
    MIN(`Process temperature [K]`) AS min_process_temp,
    MAX(`Process temperature [K]`) AS max_process_temp,
    MIN(`Rotational speed [rpm]`) AS min_rpm,
    MAX(`Rotational speed [rpm]`) AS max_rpm,
    MIN(`Torque [Nm]`) AS min_torque,
    MAX(`Torque [Nm]`) AS max_torque,
    MIN(`Tool wear [min]`) AS min_tool_wear,
    MAX(`Tool wear [min]`) AS max_tool_wear
FROM ai4i_2020;

SELECT
    ROUND(MIN(`Process temperature [K]` - `Air temperature [K]`), 2) AS min_temp_difference,
    ROUND(MAX(`Process temperature [K]` - `Air temperature [K]`), 2) AS max_temp_difference
FROM ai4i_2020;

SELECT COUNT(*) AS invalid_temp_difference
FROM ai4i_2020
WHERE `Process temperature [K]` <= `Air temperature [K]`;

SELECT * FROM ai4i_2020
WHERE `Type` NOT IN ('L', 'M', 'H');
SELECT * FROM ai4i_2020
WHERE `Machine failure` NOT IN (0, 1)
   OR TWF NOT IN (0, 1)
   OR HDF NOT IN (0, 1)
   OR PWF NOT IN (0, 1)
   OR OSF NOT IN (0, 1)
   OR RNF NOT IN (0, 1);
   
SELECT * FROM ai4i_2020
WHERE `Air temperature [K]` <= 0
   OR `Process temperature [K]` <= 0
   OR `Rotational speed [rpm]` <= 0
   OR `Torque [Nm]` <= 0
   OR `Tool wear [min]` < 0;
   
   SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT UDI) AS unique_udi,
    COUNT(DISTINCT `Product ID`) AS unique_products,
    SUM(`Machine failure` = 1) AS failed_records,
    SUM(`Machine failure` = 0) AS normal_records,
    SUM(`UDI` IS NULL) AS missing_udi,
    SUM(`Product ID` IS NULL) AS missing_product_id,
    SUM(`Type` IS NULL) AS missing_type
FROM ai4i_2020;

SELECT
    COUNT(*) AS total_machines,
    SUM(`Machine failure`) AS failed_machines,
    COUNT(*) - SUM(`Machine failure`) AS normal_machines,
    ROUND(AVG(`Machine failure`) * 100, 2) AS failure_rate
FROM ai4i_2020;

SELECT
    `Type`,
    COUNT(*) AS total_machines,
    SUM(`Machine failure`) AS failed_machines,
    ROUND(AVG(`Machine failure`) * 100, 2) AS failure_rate
FROM ai4i_2020
GROUP BY `Type`
ORDER BY failure_rate DESC;

SELECT
    `Type`,
    ROUND(AVG(`Machine failure`) * 100, 2) AS failure_rate,
    RANK() OVER (
        ORDER BY AVG(`Machine failure`) DESC
    ) AS failure_rank
FROM ai4i_2020
GROUP BY `Type`;


WITH failure_modes AS (
    SELECT 'Tool Wear Failure' AS failure_mode, SUM(TWF) AS failure_count
    FROM ai4i_2020

    UNION ALL

    SELECT 'Heat Dissipation Failure', SUM(HDF)
    FROM ai4i_2020

    UNION ALL

    SELECT 'Power Failure', SUM(PWF)
    FROM ai4i_2020

    UNION ALL

    SELECT 'Overstrain Failure', SUM(OSF)
    FROM ai4i_2020

    UNION ALL

    SELECT 'Random Failure', SUM(RNF)
    FROM ai4i_2020
)

SELECT
    failure_mode,
    failure_count,
    RANK() OVER (ORDER BY failure_count DESC) AS failure_rank
FROM failure_modes;

SELECT
    CASE
        WHEN `Tool wear [min]` <= 50 THEN '0-50'
        WHEN `Tool wear [min]` <= 100 THEN '51-100'
        WHEN `Tool wear [min]` <= 150 THEN '101-150'
        ELSE 'Above 150'
    END AS tool_wear_band,
    COUNT(*) AS total_machines,
    SUM(`Machine failure`) AS failed_machines,
    ROUND(AVG(`Machine failure`) * 100, 2) AS failure_rate
FROM ai4i_2020
GROUP BY tool_wear_band
ORDER BY MIN(`Tool wear [min]`);

SELECT
    CASE
        WHEN `Torque [Nm]` < 20 THEN 'Below 20'
        WHEN `Torque [Nm]` < 40 THEN '20-40'
        WHEN `Torque [Nm]` < 60 THEN '40-60'
        ELSE '60 and above'
    END AS torque_band,
    COUNT(*) AS total_machines,
    SUM(`Machine failure`) AS failed_machines,
    ROUND(AVG(`Machine failure`) * 100, 2) AS failure_rate
FROM ai4i_2020
GROUP BY torque_band
ORDER BY MIN(`Torque [Nm]`);

SELECT
    CASE
        WHEN `Rotational speed [rpm]` < 1200 THEN 'Below 1200'
        WHEN `Rotational speed [rpm]` < 1500 THEN '1200-1499'
        WHEN `Rotational speed [rpm]` < 1800 THEN '1500-1799'
        ELSE '1800 and above'
    END AS rpm_band,
    COUNT(*) AS total_machines,
    SUM(`Machine failure`) AS failed_machines,
    ROUND(AVG(`Machine failure`) * 100, 2) AS failure_rate
FROM ai4i_2020
GROUP BY rpm_band
ORDER BY MIN(`Rotational speed [rpm]`);

SELECT
    CASE
        WHEN `Process temperature [K]` - `Air temperature [K]` < 10 THEN 'Below 10'
        WHEN `Process temperature [K]` - `Air temperature [K]` < 12 THEN '10-12'
        WHEN `Process temperature [K]` - `Air temperature [K]` < 14 THEN '12-14'
        ELSE '14 and above'
    END AS temperature_band,
    COUNT(*) AS total_machines,
    SUM(`Machine failure`) AS failed_machines,
    ROUND(AVG(`Machine failure`) * 100, 2) AS failure_rate
FROM ai4i_2020
GROUP BY temperature_band
ORDER BY MIN(`Process temperature [K]` - `Air temperature [K]`);

SELECT
    CASE
        WHEN `Torque [Nm]` < 20 THEN 'Below 20'
        WHEN `Torque [Nm]` < 40 THEN '20-40'
        WHEN `Torque [Nm]` < 60 THEN '40-60'
        ELSE '60 and above'
    END AS torque_band,
    CASE
        WHEN `Tool wear [min]` <= 100 THEN '0-100'
        ELSE 'Above 100'
    END AS tool_wear_band,
    COUNT(*) AS total_machines,
    SUM(`Machine failure`) AS failed_machines,
    ROUND(AVG(`Machine failure`) * 100, 2) AS failure_rate
FROM ai4i_2020
GROUP BY torque_band, tool_wear_band
ORDER BY failure_rate DESC;

-- Combined High Torque and High Tool Wear Analysis
-- Conditions: Torque >= 60 Nm and Tool Wear > 150 minutes
SELECT
    COUNT(*) AS total_machines,
    SUM(`Machine failure`) AS failed_machines,
    COUNT(*) - SUM(`Machine failure`) AS normal_machines,
    ROUND(AVG(`Machine failure`) * 100, 2) AS failure_rate
FROM ai4i_2020
WHERE `Torque [Nm]` >= 60
  AND `Tool wear [min]` > 150;


-- ==================================================
-- PROJECT FINDINGS SUMMARY
-- Predictive Maintenance & Machine Failure Analysis
-- ==================================================

-- 1. Overall Machine Failure
-- Out of 10,000 machines, 339 experienced failures.
-- The overall machine failure rate was 3.39%.

-- 2. Failure Rate by Machine Type
-- L: 3.92%, M: 2.77%, H: 2.09%.
-- Type L had the highest failure rate.

-- 3. Failure Mode Analysis
-- Heat Dissipation Failure was the most frequent
-- failure mode (115 records), followed by
-- Overstrain Failure (98) and Power Failure (95).
-- Failure modes may overlap.

-- 4. Tool Wear Analysis
-- Machines with tool wear above 150 minutes had
-- the highest failure rate at 6.06%.

-- 5. Torque Analysis
-- Machines with torque of 60 Nm and above had
-- the highest failure rate at 41.84%.

-- 6. Rotational Speed Analysis
-- The 1200-1499 RPM group had a 5.66% failure rate.
-- The below-1200 RPM group had only 4 machines,
-- so its 25% rate should not be treated as reliable.

-- 7. Temperature Difference Analysis
-- Machines with a temperature difference below
-- 10 K had a 4.35% failure rate.

-- 8. Combined Torque and Tool Wear Analysis
-- Machines with torque of 60 Nm and above and
-- tool wear above 100 minutes had a 50% failure rate
-- (61 failures out of 122 machines).

-- 9. Combined High Torque and High Tool Wear
-- Machines with torque of 60 Nm and above and
-- tool wear above 150 minutes had a 69.35% failure rate.
-- 43 failures were recorded among 62 machines.

-- 10. Overall Conclusion
-- Higher torque and tool wear were associated
-- with higher machine failure rates in this dataset.
-- These patterns can help identify machine
-- operating conditions that deserve closer monitoring.

-- Note: This is a synthetic dataset.
-- The findings show associations, not proven causes.

