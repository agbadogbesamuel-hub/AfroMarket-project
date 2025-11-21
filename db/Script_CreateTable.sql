-- ================================================================
-- BASE DE DONNÉES AFROMARKET - CREATION DES TABLES SQLITE
-- ================================================================
--
PRAGMA foreign_keys = ON;

-- ===== 1) TABLE SUPPLIERS =====
CREATE TABLE suppliers (
    supplier_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    country TEXT,
    status TEXT
);

-- ===== 2) TABLE PRODUCTS =====
CREATE TABLE products (
    product_id TEXT PRIMARY KEY,
    sku TEXT UNIQUE NOT NULL,
    name TEXT NOT NULL,
    category TEXT,
    unit_price REAL,
    currency TEXT,
    supplier_id TEXT NOT NULL,
    vat_rate REAL,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- ===== 3) TABLE CUSTOMERS =====
CREATE TABLE customers (
    customer_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    phone TEXT,
    country TEXT,
    join_date DATE
);

-- ===== 4) TABLE EMPLOYEES =====
CREATE TABLE employees (
    employee_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT,
    manager_id TEXT,
    hire_date DATE,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

-- ===== 5) TABLE ORDERS =====
CREATE TABLE orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    order_date DATE NOT NULL,
    status TEXT,
    order_total REAL,
    currency TEXT,
    employee_id TEXT,
    order_total_eur REAL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- ===== 6) TABLE ORDER_LINES =====
CREATE TABLE order_lines (
    line_id TEXT PRIMARY KEY,
    order_id TEXT NOT NULL,
    product_id TEXT NOT NULL,
    quantity INTEGER,
    unit_price REAL,
    discount_pct REAL,
    line_total REAL,
    line_total_eur REAL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ===== 7) TABLE PAYMENTS =====
CREATE TABLE payments (
    payment_id TEXT PRIMARY KEY,
    order_id TEXT NOT NULL,
    payment_date DATE,
    amount REAL,
    currency TEXT,
    method TEXT,
    amount_eur REAL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- ===== 8) TABLE SHIPMENTS =====
CREATE TABLE shipments (
    shipment_id TEXT PRIMARY KEY,
    order_id TEXT NOT NULL,
    shipped_date DATE,
    delivered_date DATE,
    carrier TEXT,
    shipping_cost REAL,
    currency TEXT,
    shipping_cost_eur REAL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- ===== 9) TABLE RETURNS =====
CREATE TABLE returns (
    return_id TEXT PRIMARY KEY,
    order_id TEXT NOT NULL,
    product_id TEXT NOT NULL,
    return_date DATE,
    reason TEXT,
    refund_amount REAL,
    currency TEXT,
    refund_amount_eur REAL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
--
---- ===== 10) TABLE SUPPORT_TICKETS =====
CREATE TABLE support_tickets (
    ticket_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    order_id TEXT NOT NULL,
    opened_date DATE,
    closed_date DATE,
    category TEXT,
    priority TEXT,
    employee_id TEXT NOT NULL,
    satisfaction_score INTEGER,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
);

-- ===== 11) TABLE EXCHANGE_RATES =====
CREATE TABLE exchange_rates (
    date DATE,
    currency TEXT,
    rate_to_eur REAL,
    PRIMARY KEY (date, currency)
);
--
-- FIN DU SCRIPT
-- ================================================================