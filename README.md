# Walmart sales analysis

**[Karl Davis · All 10 projects](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio)**  
[Ellie Receptionist](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/ellie) · [AI Research Workflow](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/research) · [n8n Waitlist](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/waitlist) · [Zayis Business Tools](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/zayis)

[View dashboard](Walmart_Sales_Project/images/Walmart_Sales_dashboard.pdf) · [Power BI source](Walmart_Sales_Project/powerbi/Walmart_Sales_Project.pbix) · [Analysis SQL](Walmart_Sales_Project/sql/03_analysis.sql)

**Where should a retail operations team investigate demand spikes before allocating staff and inventory?**

This portfolio project uses a Kaggle Walmart dataset, PostgreSQL and Power BI to compare weekly sales by store, store type and holiday status.

## What stood out

The original analysis reported roughly **$6.7 billion in sales** across the sample. Type A stores contributed more than 60%. That makes them a useful starting point for investigating demand peaks. A large share can also reflect a larger store footprint.

| Decision | Comparison | What to check |
| --- | --- | --- |
| Plan staffing | Holiday weeks versus ordinary weeks | Use the same stores and comparable dates |
| Review store mix | Revenue share by type | Compare sales per active store and week |
| Find outliers | Top ten stores by total sales | Check reporting coverage and seasonal spikes |

## Analytical approach

Aggregate sales to store and week before comparing locations. Join store attributes by store and external features by store and date. Check that total sales stay constant after each join. In Power BI, compare the weekly trend against the ranking and type breakdown.

An average over individual sales rows can differ materially from average weekly revenue per store. Define the denominator before using either measure in a staffing plan.
