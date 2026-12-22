# Retail Sales Forecasting and Trend Analysis

*When do sales peak, which stores lead, and how well can a simple baseline forecast next week's sales?*

End-to-end analysis of weekly sales for 45 Walmart stores (Feb 2010 to Oct 2012) using **Python, MySQL, and Power BI**. The project covers data cleaning, seasonality and holiday analysis, a baseline forecast with measured error, SQL validation, and an interactive dashboard.

![Dashboard](dashboard_screenshot.png)

## Key Findings

1. **Sales are strongly seasonal.** Average weekly sales per store peak in December (about $1.28M) and are lowest in January (about $0.92M). December averaged almost the same in 2010 and 2011, so the pattern repeats.
2. **The holiday flag misses the biggest weeks.** Thanksgiving weeks are about 40% above the average week, but the largest weeks of the year, the ones right before Christmas ($77M to $81M in total sales), are not flagged. The two flagged Christmas weeks come after the peak and sell below average. Because of this, flagged weeks average only about 8% more than normal weeks.
3. **Stores differ widely.** Store 20 averages about $2.1M a week and Store 33 about $0.26M, an 8x gap. The data has no store size or region, so this shows differences between stores, not performance.
4. **A simple baseline forecast works well.** "Same week last year" beat a 12-week moving average in both tests (results below).

![Total weekly sales](chart1_total_sales_trend.png)

## Forecast Results

Total weekly sales across all 45 stores were forecast with two baselines and measured with MAE (average miss) and MAPE (average miss as a % of sales):

| Test | Moving average | Same week last year |
|---|---|---|
| Normal weeks (Aug 10 to Oct 26, 2012, 12 weeks) | MAE $1.47M, MAPE 3.28% | **MAE $0.97M, MAPE 2.12%** |
| Holiday season (Nov 4 to Dec 30, 2011, 9 weeks) | MAE $9.97M, MAPE 15.61% | **MAE $2.13M, MAPE 4.02%** |

The moving average predicts a flat line, so it misses the December spikes. Same-week-last-year follows the yearly pattern.

![Forecast vs actual](chart2_forecast_vs_actual.png)

## Tools

| Tool | Used for |
|---|---|
| Python (pandas, Matplotlib) | Cleaning, exploration, charts, forecast |
| MySQL Workbench | Loading the data and reproducing the analysis in SQL |
| Power BI | Interactive dashboard with KPIs, charts, and slicers |

## Dataset

[Walmart Dataset](https://www.kaggle.com/datasets/yasserh/walmart-dataset) (Kaggle): 6,435 rows and 8 columns of weekly sales for 45 stores, from 2010-02-05 to 2012-10-26 (143 weeks per store). Columns: Store, Date, Weekly_Sales, Holiday_Flag, Temperature, Fuel_Price, CPI, Unemployment.

## Data Cleaning (Python)

- Checked for missing values (none) and duplicate rows (none).
- Converted `Date` from text to a real date. The source format is day-month-year, so it was parsed with an explicit format.
- Sorted by store and date, and added Year, Month, and Week columns.
- Confirmed every store has 143 complete weeks, and that the holiday flag marks 10 weeks per store.

## SQL Analysis

The cleaned data was loaded into MySQL (`walmart_load.sql`), and five queries (`walmart_queries.sql`) reproduced the Python results:

- Average weekly sales by month (`GROUP BY`)
- Top stores by average weekly sales
- Holiday vs non-holiday weeks
- Biggest week-over-week jumps (`LAG`, CTE)
- Same-week-last-year forecast error (`LAG(x, 52)`): MAE 0.97 and MAPE 2.12, matching the Python result exactly

## Power BI Dashboard

`walmart_dashboard.pbix` contains KPI cards (total sales, stores, average weekly sales), a total weekly sales trend, average weekly sales by month, the top 10 stores, holiday vs normal weeks, and slicers for Year and Store.

## Limitations

- The data covers about 2.7 years, so 2010 and 2012 are partial years.
- The holiday-season test used one season (2011) and 9 weeks, so the error figures are a rough guide.
- December 2010 and 2011 were almost identical, which favors the same-week-last-year method. It could do worse in a year that behaves differently.
- This is a baseline forecast, not a machine learning model.
- Store differences cannot be explained without store size or region data.

## Files

| File | Description |
|---|---|
| `walmart_sales_analysis.ipynb` | Python notebook: cleaning, analysis, forecast |
| `walmart_clean.csv` | Cleaned dataset |
| `walmart_load.sql` | Creates and loads the MySQL table |
| `walmart_queries.sql` | SQL analysis queries |
| `walmart_dashboard.pbix` | Power BI dashboard |
| `chart1_total_sales_trend.png` | Total weekly sales chart |
| `chart2_forecast_vs_actual.png` | Forecast vs actual chart |
