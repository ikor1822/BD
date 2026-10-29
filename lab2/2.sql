-- Многотабличные запросы
SELECT
    r.rental_id,
    c.full_name,
    ca.brand,
    ca.model,
    cc.name AS category,
    r.start_date,
    r.finish_date,
    r.total_price,
    r.status
FROM rentals AS r
JOIN customers AS c ON c.customer_id = r.customer_id
JOIN cars AS ca ON ca.car_id = r.car_id
JOIN car_categories AS cc ON cc.category_id = ca.category_id
ORDER BY r.start_date;


SELECT
    c.customer_id,
    c.full_name,
    c.email
FROM customers AS c
LEFT JOIN rentals AS r ON r.customer_id = c.customer_id
WHERE r.rental_id IS NULL;


SELECT
    ca.car_id,
    ca.brand,
    ca.model,
    cc.name AS category,
    r.rental_id,
    r.status,
    r.start_date,
    r.finish_date
FROM cars AS ca
JOIN car_categories AS cc
    ON cc.category_id = ca.category_id
LEFT JOIN rentals AS r
    ON r.car_id = ca.car_id
   AND r.status != 'cancelled'
   AND r.start_date <= CURRENT_DATE
   AND r.finish_date > CURRENT_DATE
WHERE ca.active = TRUE
  AND cc.name = 'Бизнес'
  AND r.rental_id IS NULL;



-- Агрегация и группировка
SELECT
    c.customer_id,
    c.full_name,
    COUNT(r.rental_id) AS rental_count,
    COALESCE(SUM(r.total_price), 0) AS total_spent,
    ROUND(AVG(r.total_price), 2) AS average_rental_price
FROM customers AS c
LEFT JOIN rentals AS r ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;



SELECT
    cc.name AS category,
    COUNT(r.rental_id) AS rental_count,
    SUM(r.total_price) AS total_revenue,
    ROUND(AVG(r.total_price), 2) AS average_price
FROM car_categories AS cc
JOIN cars AS ca ON ca.category_id = cc.category_id
JOIN rentals AS r ON r.car_id = ca.car_id
GROUP BY cc.category_id, cc.name
HAVING SUM(r.total_price) > 10000
ORDER BY total_revenue DESC;


SELECT
    cc.name AS category,
    COUNT(r.rental_id) AS rental_count,
    ROUND(AVG(r.total_price), 2) AS average_price,
    MIN(r.total_price) AS min_price,
    MAX(r.total_price) AS max_price,
    ROUND(AVG(r.finish_date - r.start_date), 2) AS average_duration_days
FROM car_categories AS cc
JOIN cars AS ca ON ca.category_id = cc.category_id
JOIN rentals AS r ON r.car_id = ca.car_id
GROUP BY cc.category_id, cc.name
ORDER BY cc.name;
