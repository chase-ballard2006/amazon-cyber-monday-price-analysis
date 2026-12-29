# Amazon Cyber Monday Price Analysis

## Project Overview

This project analyzes Amazon product pricing trends before, during, and after Cyber Monday 2026 using SQL.

The objective is to identify when holiday price reductions began and measure how quickly prices recovered following Cyber Monday.

## Business Question

> **When did prices drop, and how fast did they come back after Cyber Monday?**

---

## Dataset Overview

| Attribute | Details |
|---|---|
| Source | Kaggle — FlyByAPIs |
| Total Observations | Approximately 240,000 |
| Unique Products | 5,500 |
| Columns | 6 |
| Collection Period | November 1 – December 16, 2026 |
| Analysis Period | November 5 – December 16, 2026 |

## Tools and Technical Skills

**Tools**
- MySQL
- MySQL Workbench

**Technical Skills**
- Data cleaning and validation
- Aggregate functions
- Conditional filtering
- GROUP BY and HAVING
- Common Table Expressions (CTEs)
- INNER JOINs
- Percentage change analysis

---

## Data Cleaning and Validation

Before conducting the analysis, the dataset was examined for completeness, missing prices, and product availability.

- **November 5** was selected as the analysis start date because all 5,500 unique products were represented by this date.
- **4.47%** of available observations contained missing prices.
- **100%** of unavailable observations contained missing prices.
- Missing-price observations were retained to preserve availability information but excluded from price calculations.

## Analysis Methodology

### 1. Daily Average Price Analysis

Daily average prices and valid price counts were calculated to identify pricing trends throughout the holiday shopping period.

### 2. Matched Product Analysis

A Common Table Expression (CTE) and INNER JOIN were used to isolate **4,806 products** with valid prices across four selected dates.

This approach allowed for a more consistent comparison by reducing the influence of changes in product availability.

---

## Key Findings

### Holiday Price Reductions

- Average prices declined from **$65.87 to $60.82** between November 19 and November 20, representing a **7.67% decrease**.
- The lowest overall daily average price was **$59.45 on November 24**, six days before Cyber Monday.

### Matched Product Results

| Date | Average Price | Products |
|---|---:|---:|
| November 19 | $62.25 | 4,806 |
| November 24 | $57.55 | 4,806 |
| November 30 — Cyber Monday | $57.31 | 4,806 |
| December 2 | $62.14 | 4,806 |

### Price Change Summary

| Metric | Result |
|---|---:|
| Price decline from November 19 to Cyber Monday | **7.94%** |
| Price increase within two days after Cyber Monday | **8.43%** |
| Observed price decline recovered by December 2 | **97.77%** |

---

## Conclusion

Holiday price reductions began well before Cyber Monday, with a substantial decrease observed **ten days before the event**.

Prices recovered rapidly following Cyber Monday, with nearly the entire observed average price decline reversed within two days among matched products.

### Business Insight

These findings suggest that consumers may benefit from monitoring product prices before major holiday shopping events rather than waiting exclusively for Black Friday or Cyber Monday.

## Limitations

- Missing prices prevented all products from being included in the matched analysis.
- The matched analysis represented **87.38% of unique products**.
- Only four selected dates were examined in the matched product analysis.
- Average price movements do not necessarily reflect individual product pricing behavior.

---

## Repository Structure

| File or Directory | Description |
|---|---|
| `data/` | Source dataset |
| `documentation/` | Detailed project documentation |
| `sql/data_validation_cleaning.sql` | Data preparation and validation |
| `sql/data_analysis.sql` | Pricing trend and matched product analysis |

## Data Source and Attribution

- **Dataset:** [Amazon Products Dataset 2026 — US](https://www.kaggle.com/datasets/flybyapis/amazon-products-dataset-2026-us)
- **Publisher:** FlyByAPIs
- **License:** [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/)

Data preparation, filtering, and analysis were performed using SQL for this independent portfolio project.

The original CSV is included without modification. All analytical filtering was performed in SQL.
