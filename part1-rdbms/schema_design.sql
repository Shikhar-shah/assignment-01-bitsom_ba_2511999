
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS sales_reps;

CREATE TABLE sales_reps (
    sales_rep_id   INT          PRIMARY KEY,
    rep_name       VARCHAR(100) NOT NULL,
    rep_email      VARCHAR(150) NOT NULL UNIQUE,
    rep_phone      VARCHAR(20)  NOT NULL,
    rep_region     VARCHAR(100)
);

CREATE TABLE customers (
    customer_id    INT          PRIMARY KEY,
    customer_name  VARCHAR(100) NOT NULL,
    customer_email VARCHAR(150) NOT NULL UNIQUE,
    customer_phone VARCHAR(20)  NOT NULL,
    customer_city  VARCHAR(100) NOT NULL,
    customer_state VARCHAR(100)
);

CREATE TABLE products (
    product_id       INT           PRIMARY KEY,
    product_name     VARCHAR(150)  NOT NULL,
    product_category VARCHAR(100)  NOT NULL,
    unit_price       DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    supplier_name    VARCHAR(150)
);

CREATE TABLE orders (
    order_id      INT  PRIMARY KEY,
    customer_id   INT  NOT NULL,
    sales_rep_id  INT  NOT NULL,
    order_date    DATE NOT NULL,
    order_status  VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (customer_id)  REFERENCES customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES sales_reps(sales_rep_id)
);

CREATE TABLE order_items (
    item_id     INT           PRIMARY KEY,
    order_id    INT           NOT NULL,
    product_id  INT           NOT NULL,
    quantity    INT           NOT NULL CHECK (quantity > 0),
    unit_price  DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- sample data

INSERT INTO sales_reps (sales_rep_id, rep_name, rep_email, rep_phone, rep_region) VALUES
(1, 'Amit Sharma',   'amit.sharma@company.com',   '9876543210', 'West'),
(2, 'Priya Nair',    'priya.nair@company.com',    '9876543211', 'South'),
(3, 'Rohit Verma',   'rohit.verma@company.com',   '9876543212', 'North'),
(4, 'Sunita Joshi',  'sunita.joshi@company.com',  '9876543213', 'East'),
(5, 'Karan Mehta',   'karan.mehta@company.com',   '9876543214', 'Central');

INSERT INTO customers (customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state) VALUES
(101, 'Rahul Mehta',    'rahul.mehta@gmail.com',    '9123456701', 'Mumbai',    'Maharashtra'),
(102, 'Sneha Patel',    'sneha.patel@gmail.com',    '9123456702', 'Ahmedabad', 'Gujarat'),
(103, 'Arjun Rao',      'arjun.rao@gmail.com',      '9123456703', 'Bangalore', 'Karnataka'),
(104, 'Divya Kapoor',   'divya.kapoor@gmail.com',   '9123456704', 'Mumbai',    'Maharashtra'),
(105, 'Vikram Singh',   'vikram.singh@gmail.com',   '9123456705', 'Delhi',     'Delhi'),
(106, 'Meena Iyer',     'meena.iyer@gmail.com',     '9123456706', 'Chennai',   'Tamil Nadu'),
(107, 'Ravi Gupta',     'ravi.gupta@gmail.com',     '9123456707', 'Pune',      'Maharashtra');

INSERT INTO products (product_id, product_name, product_category, unit_price, supplier_name) VALUES
(201, 'Wireless Keyboard',  'Electronics',    1299.00, 'TechSource India'),
(202, 'USB-C Hub',          'Electronics',    1999.00, 'TechSource India'),
(203, 'Office Chair',       'Furniture',      8999.00, 'ComfortZone Ltd'),
(204, 'Notebook Pack',      'Stationery',      299.00, 'PaperWorks Co'),
(205, 'Standing Desk',      'Furniture',     15999.00, 'ComfortZone Ltd'),
(206, 'Bluetooth Speaker',  'Electronics',    3499.00, 'SoundWave India'),
(207, 'Sticky Notes Set',   'Stationery',      149.00, 'PaperWorks Co');

INSERT INTO orders (order_id, customer_id, sales_rep_id, order_date, order_status) VALUES
(1001, 101, 1, '2024-01-05', 'Delivered'),
(1002, 102, 2, '2024-01-12', 'Delivered'),
(1003, 103, 3, '2024-02-01', 'Shipped'),
(1004, 104, 1, '2024-02-14', 'Delivered'),
(1005, 105, 4, '2024-03-03', 'Pending'),
(1006, 101, 2, '2024-03-18', 'Delivered'),
(1007, 106, 5, '2024-04-07', 'Cancelled'),
(1008, 107, 3, '2024-04-20', 'Shipped');

INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES
(3001, 1001, 201, 2, 1299.00),
(3002, 1001, 204, 5,  299.00),
(3003, 1002, 203, 1, 8999.00),
(3004, 1003, 202, 3, 1999.00),
(3005, 1004, 205, 1,15999.00),
(3006, 1005, 206, 2, 3499.00),
(3007, 1006, 201, 1, 1299.00),
(3008, 1006, 207, 4,  149.00),
(3009, 1007, 204, 2,  299.00),
(3010, 1008, 202, 2, 1999.00),
(3011, 1008, 206, 1, 3499.00);
