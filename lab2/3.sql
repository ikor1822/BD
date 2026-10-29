-- Сравнение с вычисляемым показателем
SELECT
    ca.car_id,
    ca.brand,
    ca.model,
    cc.name AS category,
    COALESCE(SUM(r.total_price), 0) AS total_revenue
FROM cars AS ca
JOIN car_categories AS cc
    ON cc.category_id = ca.category_id
LEFT JOIN rentals AS r
    ON r.car_id = ca.car_id
   AND r.status = 'completed'
GROUP BY ca.car_id, ca.brand, ca.model, cc.name, ca.category_id
HAVING COALESCE(SUM(r.total_price), 0) > (
    SELECT AVG(car_revenue)
    FROM (
        SELECT
            ca2.car_id,
            COALESCE(SUM(r2.total_price), 0) AS car_revenue
        FROM cars AS ca2
        LEFT JOIN rentals AS r2
            ON r2.car_id = ca2.car_id
           AND r2.status = 'completed'
        WHERE ca2.category_id = ca.category_id
        GROUP BY ca2.car_id
    ) AS category_revenues
)
ORDER BY total_revenue DESC;



--  Проверка существования связанных данных
SELECT
    c.customer_id,
    c.full_name,
    c.email
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM rentals AS r WHERE r.customer_id = c.customer_id
      AND r.status = 'completed'
      AND r.total_price > 10000
);



-- 3.3. Поиск отсутствующих событий
SELECT
    r.rental_id,
    r.customer_id,
    r.car_id,
    r.total_price,
    r.finish_date
FROM rentals AS r
WHERE r.status = 'completed' AND NOT EXISTS (
      SELECT 1
      FROM payments AS p
      WHERE p.rental_id = r.rental_id
  );


--  Коррелированный подзапрос

SELECT
    ca.car_id,
    ca.brand,
    ca.model,
    cc.name AS category,
    COALESCE(SUM(r.total_price), 0) AS total_revenue
FROM cars AS ca
JOIN car_categories AS cc
    ON cc.category_id = ca.category_id
LEFT JOIN rentals AS r
    ON r.car_id = ca.car_id
   AND r.status = 'completed'
GROUP BY ca.car_id, ca.brand, ca.model, cc.name, ca.category_id
HAVING COALESCE(SUM(r.total_price), 0) > (
    SELECT AVG(car_revenue)
    FROM (
        SELECT
            ca2.car_id,
            COALESCE(SUM(r2.total_price), 0) AS car_revenue
        FROM cars AS ca2
        LEFT JOIN rentals AS r2
            ON r2.car_id = ca2.car_id
           AND r2.status = 'completed'
        WHERE ca2.category_id = ca.category_id
        GROUP BY ca2.car_id
    ) AS category_revenues
)
ORDER BY total_revenue DESC;