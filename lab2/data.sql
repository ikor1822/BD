INSERT INTO customers (full_name, email, phone)
VALUES
('Александр Смирнов', 'a.smirnov@example.com', '+79991000001'),
('Дмитрий Кузнецов', 'd.kuznetsov@example.com', '+79991000002'),
('Максим Попов', 'm.popov@example.com', '+79991000003'),
('Артём Васильев', 'a.vasiliev@example.com', '+79991000004'),
('Иван Петров', 'i.petrov@example.com', '+79991000005'),
('Михаил Соколов', 'm.sokolov@example.com', '+79991000006'),
('Андрей Михайлов', 'a.mikhailov@example.com', '+79991000007'),
('Кирилл Новиков', 'k.novikov@example.com', '+79991000008'),
('Егор Фёдоров', 'e.fedorov@example.com', '+79991000009'),
('Никита Морозов', 'n.morozov@example.com', '+79991000010'),
('Сергей Волков', 's.volkov@example.com', '+79991000011'),
('Роман Алексеев', 'r.alekseev@example.com', '+79991000012'),
('Павел Лебедев', 'p.lebedev@example.com', '+79991000013'),
('Денис Семёнов', 'd.semenov@example.com', '+79991000014'),
('Владислав Егоров', 'v.egorov@example.com', '+79991000015'),
('Алексей Павлов', 'a.pavlov@example.com', '+79991000016'),
('Тимур Козлов', 't.kozlov@example.com', '+79991000017'),
('Илья Степанов', 'i.stepanov@example.com', '+79991000018'),
('Матвей Николаев', 'm.nikolaev@example.com', '+79991000019'),
('Константин Орлов', 'k.orlov@example.com', '+79991000020'),
('Ольга Иванова', 'o.ivanova@example.com', '+79991000021'),
('Анна Смирнова', 'anna.smirnova@example.com', '+79991000022'),
('Мария Кузнецова', 'm.kuznetsova@example.com', '+79991000023'),
('Екатерина Попова', 'e.popova@example.com', '+79991000024'),
('Дарья Васильева', 'd.vasilieva@example.com', '+79991000025'),
('Анастасия Петрова', 'a.petrova@example.com', '+79991000026'),
('Полина Соколова', 'p.sokolova@example.com', '+79991000027'),
('Елена Михайлова', 'e.mikhailova@example.com', '+79991000028'),
('София Новикова', 's.novikova@example.com', '+79991000029'),
('Виктория Фёдорова', 'v.fedorova@example.com', '+79991000030'),
('Игорь Волков', 'i.volkov@example.com', '+79991000031'),
('Наталья Алексеева', 'n.alekseeva@example.com', '+79991000032'),
('Вадим Лебедев', 'v.lebedev@example.com', '+79991000033'),
('Юлия Семёнова', 'y.semenova@example.com', '+79991000034'),
('Олег Егоров', 'o.egorov@example.com', '+79991000035'),
('Татьяна Павлова', 't.pavlova@example.com', '+79991000036'),
('Григорий Козлов', 'g.kozlov@example.com', '+79991000037'),
('Ксения Степанова', 'k.stepanova@example.com', '+79991000038'),
('Борис Николаев', 'b.nikolaev@example.com', '+79991000039'),
('Людмила Орлова', 'l.orlova@example.com', '+79991000040')
ON CONFLICT DO NOTHING;




INSERT INTO car_categories (name, price)
VALUES
    ('Эконом', 2500.00),
    ('Комфорт', 3500.00),
    ('Бизнес', 5000.00),
    ('Внедорожник', 6000.00)
ON CONFLICT (name) DO NOTHING;




INSERT INTO cars (brand, model, car_year, category_id)
SELECT
    v.brand,
    v.model,
    v.car_year,
    cc.category_id
FROM (
    VALUES
    ('Kia', 'Rio', 2022, 'Эконом'),
    ('Hyundai', 'Solaris', 2023, 'Эконом'),
    ('Volkswagen', 'Polo', 2021, 'Эконом'),
    ('Renault', 'Logan', 2022, 'Эконом'),
    ('Skoda', 'Rapid', 2021, 'Эконом'),
    ('Kia', 'Ceed', 2023, 'Комфорт'),
    ('Hyundai', 'Elantra', 2024, 'Комфорт'),
    ('Toyota', 'Corolla', 2023, 'Комфорт'),
    ('Skoda', 'Octavia', 2024, 'Комфорт'),
    ('Volkswagen', 'Jetta', 2022, 'Комфорт'),
    ('Toyota', 'Camry', 2023, 'Бизнес'),
    ('Kia', 'K5', 2024, 'Бизнес'),
    ('BMW', '320i', 2022, 'Бизнес'),
    ('Mercedes-Benz', 'C200', 2023, 'Бизнес'),
    ('Audi', 'A4', 2024, 'Бизнес'),
    ('Toyota', 'RAV4', 2023, 'Внедорожник'),
    ('Hyundai', 'Tucson', 2024, 'Внедорожник'),
    ('Kia', 'Sportage', 2023, 'Внедорожник'),
    ('Volkswagen', 'Tiguan', 2022, 'Внедорожник'),
    ('Mazda', 'CX-5', 2024, 'Внедорожник'),
    ('Nissan', 'Qashqai', 2022, 'Внедорожник'),
    ('Haval', 'Jolion', 2024, 'Внедорожник'),
    ('Geely', 'Coolray', 2023, 'Внедорожник'),
    ('Chery', 'Tiggo 7 Pro', 2024, 'Внедорожник'),
    ('Exeed', 'TXL', 2023, 'Внедорожник'),
    ('Skoda', 'Superb', 2022, 'Бизнес'),
    ('Toyota', 'Camry', 2024, 'Бизнес'),
    ('Mercedes-Benz', 'E200', 2023, 'Бизнес'),
    ('BMW', '520i', 2024, 'Бизнес'),
    ('Audi', 'A6', 2022, 'Бизнес'),
    ('Hyundai', 'Creta', 2023, 'Внедорожник'),
    ('Renault', 'Duster', 2022, 'Внедорожник'),
    ('Kia', 'K5', 2022, 'Бизнес'),
    ('Skoda', 'Karoq', 2023, 'Внедорожник'),
    ('Volkswagen', 'Passat', 2021, 'Бизнес')
) AS v(brand, model, car_year, category_name)
JOIN car_categories cc ON cc.name = v.category_name
WHERE NOT EXISTS (
    SELECT 1
    FROM cars c
    WHERE c.brand = v.brand
      AND c.model = v.model
      AND c.car_year = v.car_year
);




WITH selected_cars AS (
    SELECT
        c.car_id,
        cc.price,
        row_number() OVER (ORDER BY c.car_id) AS rn
    FROM cars c
    JOIN car_categories cc ON cc.category_id = c.category_id
    WHERE c.active = true
),
selected_customers AS (
    SELECT
        customer_id,
        row_number() OVER (ORDER BY customer_id) AS rn
    FROM customers
    WHERE email IN (
        'a.smirnov@example.com',
        'd.kuznetsov@example.com',
        'm.popov@example.com',
        'a.vasiliev@example.com',
        'i.petrov@example.com',
        'm.sokolov@example.com',
        'a.mikhailov@example.com',
        'k.novikov@example.com',
        'e.fedorov@example.com',
        'n.morozov@example.com',
        's.volkov@example.com',
        'r.alekseev@example.com',
        'p.lebedev@example.com',
        'd.semenov@example.com',
        'v.egorov@example.com',
        'a.pavlov@example.com',
        't.kozlov@example.com',
        'i.stepanov@example.com',
        'm.nikolaev@example.com',
        'k.orlov@example.com'
    )
),
rental_data AS (
    SELECT
        i,
        c.car_id,
        c.price,
        cu.customer_id,
        DATE '2026-01-05' + ((i * 5 + i / 4) % 285)::integer AS start_date, (2 + i % 6)::integer AS duration
    FROM generate_series(1, 60) AS s(i)
    JOIN selected_cars c ON c.rn = ((i - 1) % (SELECT COUNT(*) FROM selected_cars)) + 1
    JOIN selected_customers cu ON cu.rn = ((i * 7 - 1) % 20) + 1
)
INSERT INTO rentals (customer_id, car_id, start_date, finish_date, total_price, status)
SELECT
    customer_id,
    car_id,
    start_date,
    start_date + duration,
    price * duration,
    CASE
        WHEN i % 10 IN (0, 1) THEN 'cancelled'
        WHEN start_date + duration < CURRENT_DATE THEN 'completed'
        ELSE 'created'
    END
FROM rental_data
WHERE NOT EXISTS (
    SELECT 1
    FROM rentals r
    WHERE r.car_id = rental_data.car_id
      AND r.start_date = rental_data.start_date
);




INSERT INTO payments (
    rental_id, payment_date, amount, payment_method
)
SELECT
    r.rental_id,
    r.finish_date,
    r.total_price,
    CASE
        WHEN r.rental_id % 3 = 0 THEN 'card'
        WHEN r.rental_id % 3 = 1 THEN 'SBP'
        ELSE 'cash'
    END
FROM rentals r
WHERE r.status = 'completed'
  AND NOT EXISTS (
      SELECT 1
      FROM payments p
      WHERE p.rental_id = r.rental_id
  );
