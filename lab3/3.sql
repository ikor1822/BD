-- материализованное представление с ежемесячной статистикой завершённых аренд по категориям автомобилей, включающей количество аренд, общую и среднюю выручку.

CREATE MATERIALIZED VIEW mv_weekly_category_stats AS
SELECT
    DATE_TRUNC('week', r.start_date)::DATE AS week_start,
    cc.name AS category,
    COUNT(r.rental_id) AS rental_count,
    SUM(r.total_price) AS total_revenue,
    ROUND(AVG(r.total_price), 2) AS avg_revenue
FROM rentals AS r
JOIN cars AS ca
    ON ca.car_id = r.car_id
JOIN car_categories AS cc
    ON cc.category_id = ca.category_id
WHERE r.status = 'completed'
GROUP BY
    DATE_TRUNC('week', r.start_date)::DATE,
    cc.category_id,
    cc.name;


SELECT *
FROM mv_weekly_category_stats
ORDER BY week_start, category;
