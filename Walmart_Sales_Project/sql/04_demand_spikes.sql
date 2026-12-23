-- Rank weekly demand spikes against the four preceding observations.
-- Require 28 days between the current week and the fourth preceding week.
WITH weekly AS (
    SELECT store, sale_date, SUM(weekly_sales) AS revenue, BOOL_OR(is_holiday) AS holiday
    FROM sales GROUP BY store, sale_date
), history AS (
    SELECT *, LAG(revenue) OVER series AS prior_week,
           LAG(sale_date,4) OVER series AS start_week,
           AVG(revenue) OVER (series ROWS BETWEEN 4 PRECEDING AND 1 PRECEDING) AS baseline
    FROM weekly WINDOW series AS (PARTITION BY store ORDER BY sale_date)
), changes AS (
    SELECT *, 100 * (revenue / NULLIF(baseline,0) - 1) AS lift_pct
    FROM history WHERE sale_date - start_week = 28
), ranked AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY store ORDER BY lift_pct DESC NULLS LAST, sale_date) AS spike_rank
    FROM changes WHERE lift_pct > 0
)
SELECT store, sale_date, holiday, revenue, prior_week, ROUND(baseline,2) AS prior_four_mean,
       ROUND(lift_pct,2) AS increase_pct, spike_rank
FROM ranked WHERE spike_rank <= 3 ORDER BY lift_pct DESC, store, sale_date;
