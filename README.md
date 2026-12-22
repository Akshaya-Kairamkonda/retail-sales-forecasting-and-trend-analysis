# Retail Sales Forecasting and Trend Analysis

**When do sales peak, which stores lead, and how well can a simple baseline forecast next week's sales?**

An end-to-end data analytics project analyzing weekly sales data from 45 Walmart stores (February 2010 – October 2012) using **Python, MySQL, and Power BI**.

The project covers data cleaning, exploratory data analysis, seasonality analysis, holiday impact, baseline forecasting, SQL validation, and interactive dashboard development.

![Dashboard](dashboard_screenshot.png)

## Key Findings

1. **Sales Seasonality:** Average weekly sales per store peak in December (approximately $1.28M) and reach their lowest in January (approximately $0.92M).

2. **Holiday Impact:** Thanksgiving weeks show approximately 40% higher sales than an average week. However, the biggest sales weeks occur just before Christmas and are not marked as holiday weeks in the dataset.

3. **Store Performance:** Store 20 records the highest average weekly sales at approximately $2.1M, while Store 33 records the lowest at approximately $0.26M.

4. **Forecasting Performance:** The Same Week Last Year method outperforms the 12-week Moving Average method in both normal and holiday-season testing.

![Total Weekly Sales Trend](chart1_total_sales_trend.png)

## Forecast Results

Total weekly sales across all 45 stores were forecast using two baseline methods.

| Test Period | Moving Average MAPE | Same Week Last Year MAPE |
|---|---:|---:|
| Normal Weeks (12 weeks) | 3.28% | **2.12%** |
| Holiday Season (9 weeks) | 15.61% | **4.02%** |

The Same Week Last Year method performs better because it captures recurring yearly sales patterns, including seasonal peaks.

![Forecast vs Actual](chart2_forecast_vs_actual.png)

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python (Pandas, Matplotlib) | Data cleaning, EDA, visualization, forecasting |
| MySQL Workbench | Data loading, SQL analysis, validation |
| Power BI | Interactive dashboard and business insights |

## Dataset

**Source:** [Walmart Sales Dataset – Kaggle](https://www.kaggle.com/datasets/yasserh/walmart-dataset)

- 6,435 rows
- 45 Walmart stores
- 8 columns
- 143 weeks per store
- Date range: February 5, 2010 – October 26, 2012

### Dataset Columns

- Store
- Date
- Weekly_Sales
- Holiday_Flag
- Temperature
- Fuel_Price
- CPI
- Unemployment

## Data Cleaning & Preparation (Python)

- Checked for missing values and duplicate records.
- Converted Date column into datetime format.
- Sorted data by Store and Date.
- Created Year, Month, and Week columns.
- Verified 143 complete weeks for each store.
- Validated holiday flags.

## SQL Analysis (MySQL)

Loaded the cleaned dataset into MySQL and performed the following analyses:

- Average weekly sales by month using `GROUP BY`.
- Top-performing stores based on average weekly sales.
- Holiday vs. non-holiday sales comparison.
- Biggest week-over-week sales changes using `LAG()` and CTEs.
- Same-week-last-year forecasting using `LAG(x, 52)`.
- Validated SQL forecasting results against Python results.

## Power BI Dashboard

Created an interactive dashboard featuring:

- Total Sales KPI
- Number of Stores
- Average Weekly Sales
- Total Weekly Sales Trend
- Average Monthly Sales
- Top 10 Stores
- Holiday vs. Normal Week Comparison
- Year and Store slicers for interactive filtering

## Project Limitations

- Dataset covers approximately 2.7 years, including partial years.
- Holiday forecasting was tested on only one holiday season.
- Same-week-last-year forecasting may perform differently when yearly patterns change.
- This project uses baseline forecasting methods rather than machine learning models.
- Store performance differences cannot be fully explained without store size or regional information.

## Project Files

| File | Description |
|---|---|
| `walmart_sales_analysis.ipynb` | Python analysis and forecasting notebook |
| `walmart_clean.csv` | Cleaned dataset |
| `walmart_load.sql` | MySQL table creation and data loading |
| `walmart_queries.sql` | SQL analysis queries |
| `walmart_dashboard.pbix` | Power BI interactive dashboard |
| `chart1_total_sales_trend.png` | Weekly sales trend chart |
| `chart2_forecast_vs_actual.png` | Forecast comparison chart |

## Conclusion

This project demonstrates an end-to-end data analytics workflow using Python, SQL, and Power BI.

The analysis identifies seasonal sales patterns, evaluates store-level differences, measures holiday impact, and compares two baseline forecasting methods.

The results show that historical seasonal patterns can provide a useful starting point for weekly retail sales forecasting.
