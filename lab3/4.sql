UPDATE rentals
SET total_price = total_price + 100
WHERE status = 'completed';


REFRESH MATERIALIZED VIEW mv_weekly_category_stats;


SELECT *
FROM mv_weekly_category_stats
ORDER BY week_start, category;
