INSERT INTO customers (full_name, email, phone)
VALUES ('Яхненко Виктория Севастьяновна', 'viktoriya.yahnenko@gmail.com', '+7 (956) 486-46-56');


INSERT INTO customers (full_name, email, phone)
VALUES ('Килис Маргарита Романовна', 'test@test.com', '+7 (925) 387-38-51');


INSERT INTO car_categories (name, price)
VALUES ('Тест', -100.00);


INSERT INTO cars (brand, model, car_year, category_id)
VALUES ('Lada', 'Granta', 1990, 1);


INSERT INTO rentals (customer_id, car_id, start_date, finish_date, total_price)
VALUES (999, 1, '2026-09-20', '2026-09-25', 17500.00);


INSERT INTO rentals (customer_id, car_id, start_date, finish_date, total_price)
VALUES (1, 6, '2026-09-20', '2026-09-15', 12500.00);


INSERT INTO payments (rental_id, payment_date, amount, payment_method)
VALUES (1, '2026-09-01', -1000.00, 'card');


INSERT INTO payments (rental_id, payment_date, amount, payment_method)
VALUES (1, '2026-09-01', 1000.00, 'bitcoin');