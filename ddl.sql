-- create table users
CREATE TABLE users (
	user_id SERIAL PRIMARY KEY,
	name VARCHAR(60),
	email VARCHAR(50),
	password VARCHAR(20),
	phone VARCHAR(16),
	created_at TIMESTAMP,
	updated_at TIMESTAMP,
	login_status BOOLEAN,
	role VARCHAR(10)
);

-- create table customers
CREATE TABLE customers (
	cust_id SERIAL PRIMARY KEY,
	user_id SERIAL,
	FOREIGN KEY (user_id) REFERENCES users(user_id),
	address VARCHAR(200)
);

-- create table drivers
CREATE TABLE drivers (
	driver_id SERIAL PRIMARY KEY,
	user_id SERIAL,
	FOREIGN KEY (user_id) REFERENCES users(user_id),
	vehicle_type VARCHAR(15),
	vehicle_merk VARCHAR(15),
	license_plate VARCHAR(10),
	rating DECIMAL
);

-- create table orders
CREATE TABLE orders (
	order_id SERIAL PRIMARY KEY,
	cust_id SERIAL,
	FOREIGN KEY (cust_id) REFERENCES customers(cust_id),
	driver_id SERIAL,
	FOREIGN KEY (driver_id) REFERENCES drivers(driver_id),
	pickup VARCHAR(200),
	destination VARCHAR(200),
	price NUMERIC,
	order_time TIMESTAMP,
	order_status VARCHAR(10)
);