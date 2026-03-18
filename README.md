# 📊 Corporate Layoffs Trend Analysis — SQL Exploratory Data Analysis

## Business Context
Between 2020 and 2023, the tech and startup ecosystem witnessed 
an unprecedented wave of corporate layoffs driven by post pandemic 
corrections, rising interest rates, and market contractions. 

This project performs an indepth exploratory analysis on a 
real world corporate layoffs dataset to uncover which industries, 
companies, and time periods were most severely impacted
delivering insights relevant to investors, HR strategists, 
and workforce planners.

> 🧹 This analysis was performed on a precleaned dataset.  
> See companion project: **Corporate Layoffs Data Quality Pipeline**  
> for the full cleaning process applied before this analysis.

---

## Business Questions Answered

| # | Business Question |
|---|---|
| 1 | Which companies had the highest total layoffs? |
| 2 | Which industries were hit hardest overall? |
| 3 | Which companies laid off 100% of their workforce? |
| 4 | What was the monthly trend of layoffs over time? |
| 5 | How did layoffs accumulate — what does the rolling total reveal? |
| 6 | Which companies were the biggest contributors to layoffs each year? |

---

## Key Findings

### 🏢 Company Level Impact
- Identified companies with the **highest absolute layoff counts**
  using aggregated totals — revealing which organisations 
  contributed most to workforce reduction across the period
- Discovered companies that laid off **100% of their workforce** 
  (percentage_laid_off = 1), cross-referenced with 
  funds_raised_millions to identify well-funded startups 
  that still collapsed entirely — a signal of deeper 
  market structural issues beyond funding

### 🏭 Industry Level Impact
- Aggregated total layoffs by industry to identify the 
  **hardest hit sectors**
- Enabled sector level benchmarking for analysts tracking 
  industry specific workforce trends

### 📅 Time Series Analysis
- Determined the **date range** of the dataset to establish 
  analytical boundaries
- Broke down layoffs **by year** to identify which years 
  saw the sharpest spikes
- Performed **month level granularity analysis** using 
  `SUBSTRING(date, 1, 7)` to track how layoffs evolved 
  month over month

### 📈 Rolling Total Analysis
- Built a **cumulative rolling total** using a CTE + 
  `SUM() OVER(ORDER BY month)` window function
- This revealed the **acceleration curve** of layoffs — 
  showing not just when layoffs happened, but how quickly 
  the total was building, critical for identifying crisis 
  inflection points

### 🏆 Annual Company Rankings
- Used `DENSE_RANK()` partitioned by year to rank companies 
  by layoffs within each year
- Revealed **which companies dominated layoff headlines 
  year by year** — showing whether the same companies 
  repeatedly appeared or whether the impact shifted across 
  the ecosystem annually

---

## Technical Approach

### Window Functions
```sql
-- Rolling cumulative layoff total over time
SELECT month, total_off,
  SUM(total_off) OVER(ORDER BY month) AS rolling_total
FROM Rolling_Total;
```
Used to track acceleration of layoffs — more analytically 
powerful than simple monthly counts alone.
```sql
-- Rank companies by layoffs within each year
DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC)
```
Enables year over year comparison of which companies 
were the biggest contributors — not possible with 
simple GROUP BY aggregations.

### CTEs (Common Table Expressions)
- Used CTEs to break complex multi step logic into 
  readable, maintainable stages
- Separates aggregation logic from ranking/window logic 
  for cleaner, more debuggable queries

---

## Skills Demonstrated

| Skill | Application |
|---|---|
| Aggregations | SUM, MAX, GROUP BY for business metrics |
| Window Functions | SUM() OVER, DENSE_RANK() OVER PARTITION BY |
| CTEs | Multi-step analytical logic |
| Date Functions | YEAR(), SUBSTRING() for time-series |
| Business Thinking | Translating data into workforce insights |

---

## Tools
- **MySQL** — full analysis performed in SQL
- **Dataset:** Real-world corporate layoffs (2020–2023)
- **Pre-processing:** See Data Cleaning companion project

---

## Files

| File | Description |
|---|---|
| `Exploration.sql` | Full exploratory analysis — all queries |

---

## Insights Summary

> - **Layoffs were not evenly distributed** — a small number 
>   of companies accounted for a disproportionate share 
>   of total workforce reductions
> - **Certain industries were structurally more vulnerable** 
>   than others regardless of funding levels
> - **Well-funded startups still failed completely** — 
>   funds raised alone did not predict survival
> - **The rolling total reveals a clear acceleration curve** — 
>   layoffs did not happen gradually but in concentrated waves

---

## Author
**Amreen Shaikh** — Data Analyst  
[LinkedIn](https://www.linkedin.com/in/amreen-shaikh-787bab1ba/) |
[GitHub](https://github.com/amreenshaikh2224)
