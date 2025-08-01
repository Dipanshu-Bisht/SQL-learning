CREATE DATABASE target_brazil_db;
USE target_brazil_db;

 CREATE TABLE customers(
	customer_id varchar(55),
    customer_unique_id varchar(55),
    customer_zip_code_prefix int,
    customer_city varchar(50),
    customer_state varchar(5)
    );


 LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/customers.csv'
    INTO TABLE customers
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\n'
    IGNORE 1 ROWS;
    
CREATE TABLE order_items(
	order_id varchar(50),
    order_item_id int,
    product_id varchar(50),
    seller_id varchar(50),
    shipping_limit_date datetime,
    price decimal(10,2),
    freight_value decimal(10,2)
	);
    
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/order_items.csv'
    INTO TABLE order_items
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\n'
    IGNORE 1 ROWS;
    
CREATE TABLE order_reviews(
	review_id varchar(50),
    order_id varchar(50),
    review_score int,
    review_comment_title varchar(35) NULL,
    review_creation_date date,
    review_answer_timestamp datetime
	);
 
LOAD DATA LOCAL INFILE 'C:/Users/YourName/Downloads/order_reviews.csv'
INTO TABLE order_reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n' 
IGNORE 1 ROWS
(
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    @order_approved_at,
    @order_delivered_carrier_date,
    @order_delivered_customer_date,
    order_estimated_delivery_date
)
SET
order_approved_at = NULLIF(@order_approved_at, ''),
order_delivered_carrier_date = NULLIF(@order_delivered_carrier_date, ''),
order_delivered_customer_date = NULLIF(@order_delivered_customer_date, '');


CREATE TABLE payments(
	order_id varchar(50),
    payment_sequential int,
    payment_type varchar(25),
    payment_installments int,
    payment_value decimal(10,2)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/payments.csv'
    INTO TABLE payments
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\n'
    IGNORE 1 ROWS;
    
CREATE TABLE products(
	product_id varchar(50),
    product_category varchar(80)NULL,
    product_name_length int NULL,
    product_description_length int NULL,
    product_photos_qty int NULL,
    product_weight_g int NULL,
    product_length_cm int NULL,
    product_height_cm int NULL,
    product_width_cm int NULL
);

drop table products;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/products.csv'
    INTO TABLE products
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\r\n'
    IGNORE 1 ROWS
    (
		product_id,
		product_category,
        @product_name_length,
        @product_description_length,
        @product_photos_qty,
        @product_weight_g,
        @product_length_cm,
        @product_height_cm,
        @product_width_cm
	)
    SET
    product_name_length = NULLIF(@product_name_length,''),
    product_description_length = NULLIF(@product_description_length,''),
    product_photos_qty = NULLIF(@product_photos_qty,''),
    product_weight_g = NULLIF( @product_weight_g,''),
    product_length_cm = NULLIF(@product_length_cm,''),
    product_height_cm = NULLIF(@product_height_cm,''),
    product_width_cm = NULLIF(@product_width_cm,'');

select * from products where product_id='09ff539a621711667c43eba6a3bd8466';

CREATE TABLE sellers (
    seller_id VARCHAR(50),
    seller_zip_code_prefix INT,
    seller_city VARCHAR(80),
    seller_state VARCHAR(10)
);

drop table sellers;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sellers.csv'
    INTO TABLE sellers
    FIELDS TERMINATED BY ','
    ENCLOSED BY '"'
    LINES TERMINATED BY '\r\n'
    IGNORE 1 ROWS;