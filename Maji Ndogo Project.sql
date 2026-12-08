/* ============================================================================
   PROJECT: Maji Ndogo Water Services — Exploratory Data Analysis (Part 2)
   TOOLS:   MySQL Workbench
   AUTHOR:  Claire Elijah
   PURPOSE: Analyze water source demand, staff allocation, seasonal water 
            quality trends, and peak queue congestion across Maji Ndogo.
   ============================================================================ */

USE md_water_services;

-- ----------------------------------------------------------------------------
-- CATEGORY 1: INFRASTRUCTURE & RESOURCE DISTRIBUTION
-- ----------------------------------------------------------------------------

-- 1.1 Average Community Demand per Well
-- Business Question: On average, how many residents rely on a single well?
-- Key Insight: Each well serves an average of 279 people, helping planners 
--              estimate population impact when prioritizing well repairs.
SELECT 
    ROUND(AVG(number_of_people_served), 0) AS avg_people_per_well
FROM 
    water_source
WHERE 
    type_of_water_source = 'well';


-- 1.2 Provincial Concentration of Water Sources
-- Business Question: Which provinces have the highest volume of water sources?
-- Key Insight: Kilimani leads with 9,510 water source locations, making it 
--              the largest region in terms of physical infrastructure.
SELECT 
    province_name, 
    COUNT(*) AS total_water_sources
FROM 
    location
GROUP BY 
    province_name
ORDER BY 
    total_water_sources DESC;


-- ----------------------------------------------------------------------------
-- CATEGORY 2: WORKFORCE & REGIONAL COVERAGE
-- ----------------------------------------------------------------------------

-- 2.1 Local Staff Presence in Dahabu
-- Business Question: How many field employees are based in the town of Dahabu?
-- Key Insight: Identifies local staffing capacity to support field inspections 
--              and maintenance in Dahabu.
SELECT 
    COUNT(*) AS dahabu_employee_count
FROM 
    employee
WHERE 
    town_name = 'Dahabu';


-- 2.2 Regional Staff Allocation in Harare, Kilimani
-- Business Question: How many employees are stationed in Harare (Kilimani)?
-- Key Insight: Only 2 employees cover Harare despite Kilimani having the 
--              highest water source volume—highlighting potential staffing gaps.
SELECT 
    COUNT(*) AS harare_kilimani_employees
FROM 
    employee
WHERE 
    province_name = 'Kilimani'
    AND town_name = 'Harare';


-- ----------------------------------------------------------------------------
-- CATEGORY 3: WATER QUALITY & QUEUE CONGESTION TRENDS
-- ----------------------------------------------------------------------------

-- 3.1 Monthly Seasonality of Clean Well Water
-- Business Question: Which months recorded the highest and lowest counts of 
--                    uncontaminated ('Clean') well water sources?
-- Key Insight: Clean water test results peak in May and drop to their lowest 
--              in December, signaling seasonal contamination patterns.
SELECT 
    MONTHNAME(date) AS month_name,
    COUNT(*) AS clean_source_count
FROM 
    well_pollution
WHERE 
    results = 'Clean'
GROUP BY 
    MONTH(date), 
    MONTHNAME(date)
ORDER BY 
    clean_source_count DESC;


-- 3.2 Hourly & Day-of-Week Water Queue Congestion (Pivot Table)
-- Business Question: At what hours and days of the week do residents experience 
--                    the longest wait times at shared water sources?
-- Key Insight: Pivoting average wait times across all 7 days pinpoints peak 
--              morning and evening rush hours to guide tap expansion projects.
SELECT 
    TIME_FORMAT(TIME(time_of_record), '%H:00') AS hour_of_day,
    ROUND(AVG(CASE WHEN DAYNAME(time_of_record) = 'Sunday' THEN time_in_queue END), 0) AS Sunday,
    ROUND(AVG(CASE WHEN DAYNAME(time_of_record) = 'Monday' THEN time_in_queue END), 0) AS Monday,
    ROUND(AVG(CASE WHEN DAYNAME(time_of_record) = 'Tuesday' THEN time_in_queue END), 0) AS Tuesday,
    ROUND(AVG(CASE WHEN DAYNAME(time_of_record) = 'Wednesday' THEN time_in_queue END), 0) AS Wednesday,
    ROUND(AVG(CASE WHEN DAYNAME(time_of_record) = 'Thursday' THEN time_in_queue END), 0) AS Thursday,
    ROUND(AVG(CASE WHEN DAYNAME(time_of_record) = 'Friday' THEN time_in_queue END), 0) AS Friday,
    ROUND(AVG(CASE WHEN DAYNAME(time_of_record) = 'Saturday' THEN time_in_queue END), 0) AS Saturday
FROM 
    visits
WHERE 
    time_in_queue != 0
GROUP BY 
    hour_of_day
ORDER BY 
    hour_of_day;