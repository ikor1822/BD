-- Комплексный аналитический отчёт с использованием CTE
WITH completed_rentals AS (
    SELECT
        r.rental_id,
        r.total_price,
        ca.category_id
    FROM rentals AS r
    JOIN cars AS ca
        ON ca.car_id = r.car_id
    WHERE r.status = 'completed'
),
category_stats AS (
    SELECT
        cc.category_id,
        cc.name AS category_name,
        COUNT(cr.rental_id) AS rental_count,
        COALESCE(SUM(cr.total_price), 0) AS total_revenue,
        AVG(cr.total_price) AS average_price,
        MIN(cr.total_price) AS min_price,
        MAX(cr.total_price) AS max_price
    FROM car_categories AS cc
    LEFT JOIN completed_rentals AS cr
        ON cr.category_id = cc.category_id
    GROUP BY cc.category_id, cc.name
),
total_stats AS (
    SELECT SUM(total_revenue) AS grand_total
    FROM category_stats
)
SELECT
    cs.category_name,
    cs.rental_count,
    cs.total_revenue,
    ROUND(cs.average_price, 2) AS average_price,
    cs.min_price,
    cs.max_price,
    ROUND(100.0 * cs.total_revenue/ NULLIF(ts.grand_total, 0),2) AS revenue_share_percent
FROM category_stats AS cs
CROSS JOIN total_stats AS ts
ORDER BY cs.total_revenue DESC;