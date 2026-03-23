-- star_schema.sql
-- Part 3 - Star Schema Design
-- Student: bitsom_ba_2511999

DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS dim_date;
DROP TABLE IF EXISTS dim_store;
DROP TABLE IF EXISTS dim_product;

CREATE TABLE dim_date (
    date_id       INT         PRIMARY KEY,
    full_date     DATE        NOT NULL,
    day_of_week   VARCHAR(10) NOT NULL,
    day_of_month  INT         NOT NULL,
    month_num     INT         NOT NULL,
    month_name    VARCHAR(15) NOT NULL,
    quarter       INT         NOT NULL,
    year          INT         NOT NULL
);

CREATE TABLE dim_store (
    store_id     INT          PRIMARY KEY,
    store_name   VARCHAR(150) NOT NULL,
    store_city   VARCHAR(100) NOT NULL,
    store_state  VARCHAR(100) NOT NULL
);

CREATE TABLE dim_product (
    product_id       INT           PRIMARY KEY,
    product_name     VARCHAR(150)  NOT NULL,
    product_category VARCHAR(100)  NOT NULL,
    product_brand    VARCHAR(100),
    unit_cost        DECIMAL(10,2) NOT NULL
);

CREATE TABLE fact_sales (
    sale_id          INT           PRIMARY KEY,
    date_id          INT           NOT NULL,
    store_id         INT           NOT NULL,
    product_id       INT           NOT NULL,
    quantity_sold    INT           NOT NULL CHECK (quantity_sold > 0),
    unit_price       DECIMAL(10,2) NOT NULL,
    total_revenue    DECIMAL(12,2) NOT NULL,
    discount_amount  DECIMAL(10,2) DEFAULT 0.00,
    net_revenue      DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (date_id)    REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id)   REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- sample data (dates cleaned to YYYY-MM-DD, categories standardized to title case)

INSERT INTO dim_date (date_id, full_date, day_of_week, day_of_month, month_num, month_name, quarter, year) VALUES
(20240105, '2024-01-05', 'Friday',    5,  1, 'January',  1, 2024),
(20240112, '2024-01-12', 'Friday',   12,  1, 'January',  1, 2024),
(20240201, '2024-02-01', 'Thursday',  1,  2, 'February', 1, 2024),
(20240214, '2024-02-14', 'Wednesday',14,  2, 'February', 1, 2024),
(20240303, '2024-03-03', 'Sunday',    3,  3, 'March',    1, 2024),
(20240318, '2024-03-18', 'Monday',   18,  3, 'March',    1, 2024),
(20240407, '2024-04-07', 'Sunday',    7,  4, 'April',    2, 2024),
(20240420, '2024-04-20', 'Saturday', 20,  4, 'April',    2, 2024),
(20240505, '2024-05-05', 'Sunday',    5,  5, 'May',      2, 2024),
(20240610, '2024-06-10', 'Monday',   10,  6, 'June',     2, 2024);

INSERT INTO dim_store (store_id, store_name, store_city, store_state) VALUES
(1, 'Mumbai Central Store',  'Mumbai',    'Maharashtra' ),
(2, 'Bangalore Tech Hub',    'Bangalore', 'Karnataka'),
(3, 'Delhi North Express',   'Delhi',     'Delhi'),
(4, 'Chennai Marina Store',  'Chennai',   'Tamil Nadu'),
(5, 'Pune West Outlet',      'Pune',      'Maharashtra');

INSERT INTO dim_product (product_id, product_name, product_category, product_brand, unit_cost) VALUES
(201, 'Wireless Keyboard',  'Electronics', 'Logitech',    800.00),
(202, 'USB-C Hub',          'Electronics', 'Anker',      1200.00),
(203, 'Office Chair',       'Furniture',   'Featherlite', 5000.00),
(204, 'Notebook Pack',      'Stationery',  'Classmate',    150.00),
(205, 'Standing Desk',      'Furniture',   'Godrej',      9000.00),
(206, 'Bluetooth Speaker',  'Electronics', 'JBL',         2000.00),
(207, 'Sticky Notes Set',   'Stationery',  '3M',            80.00);

INSERT INTO fact_sales (sale_id, date_id, store_id, product_id, quantity_sold, unit_price, total_revenue, discount_amount, net_revenue) VALUES
(5001, 20240105, 1, 201, 3, 1299.00,  3897.00,    0.00,  3897.00),
(5002, 20240105, 1, 204, 5,  299.00,  1495.00,    0.00,  1495.00),
(5003, 20240112, 2, 203, 1, 8999.00,  8999.00,  500.00,  8499.00),
(5004, 20240201, 3, 202, 2, 1999.00,  3998.00,    0.00,  3998.00),
(5005, 20240214, 1, 205, 1,15999.00, 15999.00, 1000.00, 14999.00),
(5006, 20240303, 4, 206, 3, 3499.00, 10497.00,    0.00, 10497.00),
(5007, 20240318, 2, 201, 2, 1299.00,  2598.00,  200.00,  2398.00),
(5008, 20240318, 2, 207, 6,  149.00,   894.00,    0.00,   894.00),
(5009, 20240407, 5, 204, 4,  299.00,  1196.00,    0.00,  1196.00),
(5010, 20240420, 3, 202, 2, 1999.00,  3998.00,    0.00,  3998.00),
(5011, 20240420, 3, 206, 1, 3499.00,  3499.00,  300.00,  3199.00),
(5012, 20240505, 4, 205, 2,15999.00, 31998.00, 2000.00, 29998.00),
(5013, 20240610, 1, 203, 2, 8999.00, 17998.00,    0.00, 17998.00);

