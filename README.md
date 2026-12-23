# Walmart sales analysis

[Dashboard PDF](Walmart_Sales_Project/images/Walmart_Sales_dashboard.pdf) · [Power BI model](Walmart_Sales_Project/powerbi/Walmart_Sales_Project.pbix) · [PostgreSQL analysis](Walmart_Sales_Project/sql/03_analysis.sql) · [Run the project](Walmart_Sales_Project/README.md)

**When should a district manager review staffing and inventory?** Across 45 stores, average weekly revenue was 7.8% higher in holiday weeks. Start by checking which stores consistently experience that lift before changing schedules. Revenue alone cannot determine labor hours.

![Walmart weekly sales and store mix](preview.jpg)

## Results from the Kaggle Walmart training data

| Measure | Result |
| --- | ---: |
| Sales across 421,570 department records | $6,737,218,987.11 |
| Average per department, store and week | $15,981.26 |
| Average per store and week across 6,435 observations | $1,046,964.88 |
| Holiday week average per store (450 observations) | $1,122,887.89 |
| Other weeks (5,985 observations) | $1,041,256.38 |
| Share of sales from 22 Type A stores | 64.28% |

The dashboard's **$15.98K** card averages department records. The staffing comparison first sums departments within each store and week. Matching external features by store and date preserved the full revenue total with zero unmatched store weeks.

Seasonality and the mix of dates can affect the comparison. The observed gap is descriptive.
