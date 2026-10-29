-- Добавление новой сущности и связанных с ней записей с помощью INSERT 
INSERT INTO customers (full_name, email, phone)
VALUES ('Виктор Андреев Владимирович', 'v.andreev.@gmail.com','+79112335337')
RETURNING customer_id;

INSERT INTO cars (brand, model, car_year, category_id)
VALUES ('Toyota', 'Camry',2024,(SELECT category_id FROM car_categories WHERE name = 'Бизнес'))
RETURNING car_id;



--  Изменение состояния существующей операции через UPDATE.
UPDATE customers 
SET phone = '+7 (925) 387-38-53' WHERE email = 'viktoriya.yahnenko@gmail.com'
RETURNING customer_id, full_name, phone;



-- Массовое изменение нескольких записей по содержательному условию.
UPDATE rentals
SET total_price = ROUND(total_price * 1.10, 2)
WHERE status = 'created'
  AND car_id IN (
      SELECT car_id FROM cars
      WHERE category_id = (
          SELECT category_id FROM car_categories
          WHERE name = 'Бизнес'
      )
  )
RETURNING rental_id, car_id, total_price, status;


-- Удаление записи с помощью DELETE с учётом существующих ограничений целостности.
DELETE FROM customers c WHERE c.email = 's.novikova@example.com' AND NOT EXISTS (SELECT 1 FROM rentals r WHERE r.customer_id = c.customer_id)
RETURNING customer_id, full_name, email;



-- Демонстрацию отмены изменений с помощью ROLLBACK.
BEGIN;

UPDATE rentals
SET status = 'cancelled'
WHERE status = 'created'
RETURNING rental_id, status;

SELECT status, COUNT(*) AS total
FROM rentals
GROUP BY status
ORDER BY status;

ROLLBACK;

SELECT status, COUNT(*) AS total
FROM rentals
GROUP BY status
ORDER BY status;