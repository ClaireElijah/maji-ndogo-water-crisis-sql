# Maji Ndogo Water Services Exploratory SQL Analysis (Part 2)

## Project Overview
I wrote these queries in MySQL Workbench while working through the Maji Ndogo municipal water services database (`md_water_services`). The goal was to check community demand on water sources, look at staff counts across locations, see how clean well results shift across the year, and map out queue wait times by hour and day of the week.

## What I Found
* **People per well:** On average, 279 people rely on a single well, which gives a baseline for how many residents are affected when a well needs attention.
* **Water source counts by province:** Kilimani has the highest number of water source records at 9,510, making it a major area to watch for infrastructure demand.
* **Staffing checks:** I checked employee counts in Dahabu and in Harare, Kilimani (where there are only 2 employees despite Kilimani having the highest water source count), which points to potential workload pressure.
* **Clean well results by month:** Counting `Clean` results from `well_pollution` by month shows higher counts in May and lower counts in December, pointing to seasonal shifts in water quality.
* **Wait times by hour and day:** Using `CASE WHEN` with `AVG` and `ROUND` across each day of the week breaks down average `time_in_queue` by hour (excluding `0` wait times) so peak hours stand out clearly.

## What Should Happen Next
* Check high-demand wells and high-count areas like Kilimani first so repairs help the most people.
* Compare staff counts against water source counts across towns and provinces to spot where field teams are stretched thin.
* Look closer at months with lower `Clean` well counts (such as December) to see what is driving the drop before taking action.
* Focus support or extra capacity on the days and hours with the longest queue wait times.

## SQL Functions Used
* Aggregations and sorting: `COUNT`, `AVG`, `ROUND`, `GROUP BY`, `ORDER BY`
* Filtering: `WHERE`, `AND`, `!=`
* Dates and times: `MONTHNAME`, `MONTH`, `DAYNAME`, `TIME`, `TIME_FORMAT`
* Pivoting by day: `CASE WHEN` inside `AVG`

## File in This Repo
* `Maji Ndogo Project.sql` contains the commented SQL queries from this stage[cite: 6, 8].
