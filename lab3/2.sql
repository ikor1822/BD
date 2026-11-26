-- 2.1 единый список аренд

CREATE OR REPLACE VIEW v_rental_info AS
SELECT
    r.rental_id,
    c.full_name AS customer,
    ca.brand,
    ca.model,
    cc.name AS category,
    r.start_date,
    r.finish_date,
    r.total_price,
    r.status
FROM rentals AS r
JOIN customers AS c
    ON c.customer_id = r.customer_id
JOIN cars AS ca
    ON ca.car_id = r.car_id
JOIN car_categories AS cc
    ON cc.category_id = ca.category_id;

SELECT * FROM v_rental_info;


--2.2 представление для анализа интервалов между последовательными арендами автомобилей и выявления периодов простоя более 30 дней

CREATE OR REPLACE VIEW v_car_rental_intervals AS
SELECT
    ca.car_id,
    ca.brand,
    ca.model,
    r.rental_id,
    r.start_date,
    LAG(r.start_date) OVER (
        PARTITION BY ca.car_id
        ORDER BY r.start_date, r.rental_id
    ) AS previous_start_date,
    r.start_date - LAG(r.start_date) OVER (
        PARTITION BY ca.car_id
        ORDER BY r.start_date, r.rental_id
    ) AS days_between_rentals
FROM rentals AS r
JOIN cars AS ca
    ON ca.car_id = r.car_id
WHERE r.status <> 'cancelled';

SELECT *
FROM v_car_rental_intervals
WHERE days_between_rentals > 30
ORDER BY days_between_rentals DESC;


--2.3

CREATE OR REPLACE VIEW v_active_cars AS
SELECT *
FROM cars
WHERE active = TRUE
WITH CHECK OPTION;

UPDATE v_active_cars
SET model = model || ' (тест)'
WHERE car_id = (SELECT MIN(car_id) FROM v_active_cars);

UPDATE v_active_cars
SET active = FALSE
WHERE car_id = (SELECT MIN(car_id) FROM v_active_cars);

SELECT * FROM v_active_cars;