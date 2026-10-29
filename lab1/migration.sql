BEGIN;

ALTER TABLE rentals
ADD COLUMN add_days INTEGER;

UPDATE rentals
SET add_days = 0
WHERE add_days IS NULL;

ALTER TABLE rentals
ALTER COLUMN add_days SET NOT NULL;

ALTER TABLE rentals
ADD CONSTRAINT check_add_days
CHECK (add_days >= 0);

COMMIT;


UPDATE rentals
SET add_days = 7
WHERE rental_id = 14;

UPDATE rentals AS r
SET
    finish_date = r.finish_date + r.add_days,
    total_price = r.total_price + (
        SELECT cc.price * r.add_days
        FROM cars AS c
        JOIN car_categories AS cc
            ON cc.category_id = c.category_id
        WHERE c.car_id = r.car_id),
    add_days = 0
WHERE r.rental_id = 14
  AND r.add_days > 0
  AND r.finish_date >= CURRENT_DATE
  AND NOT EXISTS (
      SELECT 1
      FROM rentals AS other
      WHERE other.car_id = r.car_id
        AND other.rental_id != r.rental_id
        AND other.start_date < r.finish_date + r.add_days
        AND other.finish_date > r.finish_date
  );


SELECT rental_id, start_date, finish_date, total_price, add_days
FROM rentals
ORDER BY rental_id;