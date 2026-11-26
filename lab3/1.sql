-- 1.1 рейтинг автомобилей по суммарной выручке внутри каждой категории
SELECT
    ca.car_id,
    ca.brand,
    ca.model,
    cc.name AS category,
    COALESCE(SUM(r.total_price), 0) AS total_revenue,
    DENSE_RANK() OVER (
        PARTITION BY ca.category_id
        ORDER BY COALESCE(SUM(r.total_price), 0) DESC
    ) AS category_rank
FROM cars AS ca
JOIN car_categories AS cc
    ON cc.category_id = ca.category_id
LEFT JOIN rentals AS r
    ON r.car_id = ca.car_id
   AND r.status = 'completed'
GROUP BY
    ca.car_id,
    ca.brand,
    ca.model,
    cc.category_id,
    cc.name
ORDER BY
    cc.name,
    category_rank;


--1.2 интервалы между последовательными арендами каждого автомобиля.

SELECT
    ca.car_id,
    ca.brand,
    ca.model,
    r.rental_id,
    r.start_date,
    r.finish_date,
    LAG(r.start_date) OVER (PARTITION BY ca.car_id ORDER BY r.start_date, r.rental_id) AS previous_start_date,
    r.start_date - LAG(r.start_date) OVER (
        PARTITION BY ca.car_id
        ORDER BY r.start_date, r.rental_id
    ) AS days_since_previous_rental
FROM rentals r
JOIN cars ca ON ca.car_id = r.car_id
WHERE r.status <> 'cancelled'
ORDER BY ca.car_id, r.start_date, r.rental_id;


--1.3 Определение доли каждой аренды в общей выручке категории автомобилей.

SELECT
    r.rental_id,
    ca.brand,
    ca.model,
    cc.name AS category,
    r.total_price AS rental_price,
    SUM(r.total_price) OVER (PARTITION BY cc.category_id) AS category_revenue,
    ROUND(100.0 * r.total_price / SUM(r.total_price) OVER (PARTITION BY cc.category_id),2) AS revenue_share_percent
FROM rentals AS r
JOIN cars AS ca
    ON ca.car_id = r.car_id
JOIN car_categories AS cc
    ON cc.category_id = ca.category_id
WHERE r.status = 'completed'
ORDER BY cc.name, r.rental_id;