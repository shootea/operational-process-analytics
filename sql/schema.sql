CREATE TABLE customers (
    customer_id varchar(10) primary key,
    customer_name varchar (100),
    city varchar (50),
    signup_date DATE
);

CREATE TABLE orders(
    order_id varchar(10) primary key,
    customer_id varchar(10),
    order_date DATE,
    payment_date DATE,
    order_amount INT
);

CREATE Table order_fulfillment (
    order_id varchar(10),
    warehouse varchar(50),
    pack_date date,
    ship_date date,
    delivery_date DATE,
    order_status varchar (20)
);


