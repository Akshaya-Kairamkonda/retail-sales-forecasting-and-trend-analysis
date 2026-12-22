USE retail;
SELECT COUNT(*) FROM sales;
SELECT COUNT(DISTINCT Store) FROM sales;
SELECT MIN(Sale_Date), MAX(Sale_Date) FROM sales;
SELECT ROUND(SUM(Weekly_Sales), 2) FROM sales;
-- Query 1: Average weekly sales per store, by month
USE retail;

SELECT Sale_Month, ROUND(AVG(Weekly_Sales)) AS avg_weekly_sales
FROM sales
GROUP BY Sale_Month
ORDER BY Sale_Month;
-- Query 2: Top 5 stores
SELECT Store, ROUND(AVG(Weekly_Sales)) AS avg_weekly_sales
FROM sales
GROUP BY Store
ORDER BY avg_weekly_sales DESC
LIMIT 5;

-- Query 3: Holiday vs non-holiday weeks
SELECT Holiday_Flag,
       COUNT(*) AS weeks,
       ROUND(AVG(Weekly_Sales)) AS avg_weekly_sales
FROM sales
GROUP BY Holiday_Flag;
-- Query 4: Biggest week-over-week jumps
WITH weekly AS (
    SELECT Sale_Date, SUM(Weekly_Sales) AS total_sales
    FROM sales
    GROUP BY Sale_Date
),
growth AS (
    SELECT Sale_Date, total_sales,
           LAG(total_sales) OVER (ORDER BY Sale_Date) AS prev_sales
    FROM weekly
)
SELECT Sale_Date,
       ROUND(total_sales / 1000000, 1) AS sales_M,
       ROUND((total_sales - prev_sales) / prev_sales * 100, 1) AS wow_pct
FROM growth
WHERE prev_sales IS NOT NULL
ORDER BY wow_pct DESC
LIMIT 5;

-- Query 5: Re-create your forecast test in SQL
WITH weekly AS (
    SELECT Sale_Date, SUM(Weekly_Sales) AS total_sales
    FROM sales
    GROUP BY Sale_Date
),
lagged AS (
    SELECT Sale_Date, total_sales,
           LAG(total_sales, 52) OVER (ORDER BY Sale_Date) AS last_year
    FROM weekly
)
SELECT ROUND(AVG(ABS(total_sales - last_year)) / 1000000, 2) AS mae_M,
       ROUND(AVG(ABS(total_sales - last_year) / total_sales) * 100, 2) AS mape_pct
FROM (SELECT * FROM lagged ORDER BY Sale_Date DESC LIMIT 12) AS last_12;