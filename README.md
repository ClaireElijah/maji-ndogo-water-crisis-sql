# Maji Ndogo Water Services — Exploratory SQL Analysis 

## Project Overview
An exploratory data analysis project conducted in **MySQL Workbench** on the Maji Ndogo municipal water services database (`md_water_services`). The analysis evaluates community demand per water source, regional staff coverage, seasonal water quality shifts, and peak hourly queue congestion to inform infrastructure planning.

## Key Findings & Business Impact
- **Community Demand per Well:** Each well serves an average of **279 residents**, providing a clear baseline for estimating population impact when prioritizing well maintenance.
- **Infrastructure Concentration:** **Kilimani** holds the highest number of water source locations (**9,510 sources**), representing the largest regional infrastructure footprint.
- **Regional Staffing Gaps:** Only **2 field employees** are stationed in **Harare, Kilimani**, despite Kilimani having the highest water source concentration—highlighting a potential workload imbalance alongside local staffing checks in **Dahabu**.
- **Seasonal Water Purity Trends:** Monthly tracking of well pollution tests reveals that uncontaminated (`Clean`) water sources peak in **May** and drop to their lowest levels in **December**, pointing to seasonal contamination risks.
- **Peak Queue Congestion:** Pivoting average wait times (`time_in_queue`) across all 7 days of the week by hour isolates peak morning and evening bottlenecks at shared water sources.

## SQL Techniques Demonstrated
- **Aggregations & Rounding:** `COUNT()`, `AVG()`, `ROUND()`, `GROUP BY`, `ORDER BY`
- **Multi-Condition Filtering:** `WHERE`, `AND`, `!=`
- **Date & Time Extraction:** `MONTHNAME()`, `MONTH()`, `DAYNAME()`, `TIME()`, `TIME_FORMAT()`
- **Conditional Pivoting:** `CASE WHEN` statements nested inside `AVG()` to reshape longitudinal visit logs into a 7-day hourly matrix

## Repository Contents
- `Maji Ndogo Project.sql` — Categorized, fully commented SQL queries covering Infrastructure Distribution, Workforce Coverage, and Water Quality & Queue Trends.
