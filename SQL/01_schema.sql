-- 1. Create the database
CREATE DATABASE customer_analytics;

USE customer_analytics;

-- 2. Staging table
CREATE TABLE orders (
    invoice_no    VARCHAR(20),
    stock_code    VARCHAR(20),
    description   VARCHAR(150),
    quantity      INT,
    invoice_date  DATETIME,
    unit_price    DECIMAL(10,2),
    customer_id   VARCHAR(20),
    country       VARCHAR(50),
    total_amount  DECIMAL(10,2)
);

-- 3. Load cleaned CSV
LOAD DATA LOCAL INFILE '/path/to/customer_orders_clean.csv'
INTO TABLE stg_orders
FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- 4. Production order table with indexes
CREATE TABLE stg_orders AS SELECT * FROM orders;
CREATE INDEX idx_customer ON stg_orders(customer_id);
CREATE INDEX idx_date     ON stg_orders(invoice_date);
CREATE INDEX idx_invoice  ON stg_orders(invoice_no);
