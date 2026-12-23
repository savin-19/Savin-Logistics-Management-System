USE warehouse_logistics;

-- 1. Products
CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2),
    reorder_level INT,
    unit_of_measure VARCHAR(20)
);

-- 2. Suppliers
CREATE TABLE suppliers (
    supplier_id VARCHAR(10) PRIMARY KEY,
    supplier_name VARCHAR(100),
    city VARCHAR(50),
    contact_email VARCHAR(100),
    phone VARCHAR(20)
);
SELECT COUNT(*) FROM products;

-- 3. Warehouses
CREATE TABLE warehouses (
    warehouse_id VARCHAR(10) PRIMARY KEY,
    warehouse_name VARCHAR(100),
    city VARCHAR(50),
    capacity_units INT
);

-- 4. Customers
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    customer_type VARCHAR(30)
);
SHOW TABLES;
SHOW TABLES;
USE warehouse_logistics;

CREATE TABLE outbound (
    outbound_id VARCHAR(15) PRIMARY KEY,
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    warehouse_id VARCHAR(10),
    quantity_requested INT,
    quantity_picked INT,
    packing_status VARCHAR(30),
    outbound_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);
CREATE TABLE shipments (
    shipment_id VARCHAR(10) PRIMARY KEY,
    order_id VARCHAR(10),
    origin_warehouse_id VARCHAR(10),
    destination_city VARCHAR(50),
    shipment_date DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    shipment_status VARCHAR(30),
    tracking_number VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (origin_warehouse_id)
    REFERENCES warehouses(warehouse_id)
);
CREATE TABLE dispatch (
    dispatch_id VARCHAR(10) PRIMARY KEY,
    order_id VARCHAR(10),
    shipment_id VARCHAR(10),
    transporter VARCHAR(50),
    vehicle_number VARCHAR(20),
    dispatch_date DATE,
    dispatch_status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);
SHOW TABLES;
USE warehouse_logistics;

-- 5. Inventory
CREATE TABLE inventory (
    inventory_id VARCHAR(10) PRIMARY KEY,
    product_id VARCHAR(10),
    warehouse_id VARCHAR(10),
    quantity_on_hand INT,
    reserved_quantity INT,
    last_updated DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);
-- 6. Inbound
CREATE TABLE inbound (
    inbound_id VARCHAR(10) PRIMARY KEY,
    supplier_id VARCHAR(10),
    product_id VARCHAR(10),
    warehouse_id VARCHAR(10),
    received_quantity INT,
    accepted_quantity INT,
    rejected_quantity INT,
    arrival_date DATE,
    inspection_status VARCHAR(50),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);
-- 7. Orders
CREATE TABLE orders (
    order_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    order_date DATE,
    required_delivery_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
SHOW TABLES;
SELECT * FROM products LIMIT 10;
SELECT COUNT(*) FROM suppliers;
SELECT COUNT(*) FROM warehouses;
SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM inventory;
SELECT COUNT(*) FROM inbound;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM outbound;
SELECT COUNT(*) FROM shipments;
SELECT COUNT(*) FROM dispatch;

SELECT * FROM shipments
ORDER BY shipment_id DESC
LIMIT 5;

SELECT * FROM dispatch
ORDER BY dispatch_id DESC
LIMIT 5;
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_shipments FROM shipments;
SELECT dispatch_id
FROM dispatch
WHERE dispatch_id IN (
'DSP0495',
'DSP0496',
'DSP0497',
'DSP0498',
'DSP0499',
'DSP0500'
)
ORDER BY dispatch_id;
SELECT
    COUNT(*) AS total_records,
    MIN(dispatch_id) AS first_id,
    MAX(dispatch_id) AS last_id
FROM dispatch;
SELECT *
FROM dispatch
WHERE dispatch_id = 'DSP0498';
SELECT COUNT(*) AS total_shipments
FROM shipments;
SELECT VERSION();
SELECT CURRENT_USER();
USE warehouse_logistics;

SHOW TABLES;
SELECT COUNT(*) FROM shipments;

SELECT COUNT(*) FROM dispatch;

SELECT COUNT(*) FROM inventory;