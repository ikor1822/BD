CREATE TABLE customers (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name text NOT NULL ,
    email text NOT NULL UNIQUE,
    phone text NOT NULL UNIQUE,
    created_at timestamptz NOT NULL DEFAULT now()
);


CREATE TABLE car_categories (
    category_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE,
    price numeric(10,2) NOT NULL CHECK (price > 0) 
);


CREATE TABLE cars (
    car_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    brand text NOT NULL,
    model text NOT NULL,
    car_year integer NOT NULL CHECK (car_year >= 2000),
    category_id bigint NOT NULL,
    active boolean NOT NULL DEFAULT true,
    FOREIGN KEY (category_id) REFERENCES car_categories(category_id)
);


CREATE TABLE rentals (
    rental_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL,
    car_id bigint NOT NULL,
    start_date date NOT NULL,
    finish_date date NOT NULL,
    total_price numeric(10,2) NOT NULL CHECK (total_price > 0),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (car_id) REFERENCES cars(car_id),
    CHECK (finish_date > start_date),
    UNIQUE (car_id, start_date)
);


CREATE TABLE payments (
    payment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    rental_id bigint NOT NULL UNIQUE,
    payment_date date NOT NULL,
    amount numeric(10,2) NOT NULL CHECK (amount > 0),
    payment_method text NOT NULL CHECK (payment_method IN ('cash', 'card', 'SBP')),
    FOREIGN KEY (rental_id) REFERENCES rentals(rental_id)
);