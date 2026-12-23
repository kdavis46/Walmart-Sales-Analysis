-- Establish the reporting grain before comparing demand.
CREATE OR REPLACE TEMP VIEW store_week AS
SELECT store, sale_date, bool_or(is_holiday) AS holiday, SUM(weekly_sales) AS revenue
FROM sales GROUP BY store, sale_date;

SELECT COUNT(*) AS department_weeks, SUM(weekly_sales) AS sales,
       ROUND(AVG(weekly_sales),2) AS avg_department_week FROM sales;

SELECT COUNT(*) AS store_weeks, ROUND(AVG(revenue),2) AS avg_store_week FROM store_week;
SELECT holiday, COUNT(*) AS store_weeks, ROUND(AVG(revenue),2) AS avg_store_week
FROM store_week GROUP BY holiday ORDER BY holiday;

SELECT s.type, COUNT(DISTINCT w.store) AS stores, SUM(revenue) AS sales,
       ROUND(100 * SUM(revenue) / SUM(SUM(revenue)) OVER (),2) AS share_pct,
       ROUND(AVG(revenue),2) AS avg_store_week
FROM store_week w JOIN stores s USING(store)
GROUP BY s.type ORDER BY sales DESC;

SELECT store, SUM(revenue) AS sales, COUNT(*) AS weeks
FROM store_week GROUP BY store ORDER BY sales DESC, store LIMIT 10;

SELECT sale_date, SUM(revenue) AS sales FROM store_week GROUP BY sale_date ORDER BY sale_date;
SELECT date_trunc('month',sale_date)::date AS month, SUM(revenue) AS sales
FROM store_week GROUP BY 1 ORDER BY 1;

-- Sales totals should match the baseline. Check for unmatched feature rows.
SELECT COUNT(*) AS joined_rows, COUNT(*) FILTER (WHERE f.store IS NULL) AS missing_features,
       SUM(w.revenue) AS joined_sales
FROM store_week w LEFT JOIN features f ON f.store=w.store AND f.feature_date=w.sale_date;
