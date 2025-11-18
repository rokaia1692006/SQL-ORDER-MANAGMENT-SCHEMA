CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATETIME NOT NULL,
    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE item (
    item_id INT PRIMARY KEY,
    unit_price DECIMAL(10,2) NOT NULL
);
CREATE TABLE order_item (
    order_id INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    item_id INT NOT NULL,
    FOREIGN KEY (item_id) REFERENCES item(item_id),
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, item_id)
);
CREATE TABLE warehouse (
    warehouse_id INT PRIMARY KEY,
    warehouse_city VARCHAR(100) NOT NULL
);
CREATE TABLE shipment (
    order_id INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    warehouse_id INT NOT NULL,
    FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id),
    ship_date DATETIME NOT NULL,
    PRIMARY KEY (order_id, warehouse_id)
);
/* .........................................*/
SELECT customer_name From customers
WHERE customer_name LIKE 'Ma%';

SELECT order_item.order_id,
COUNT(order_item.item_id) AS countofItems,
SUM(order_item.quantity * item.unit_price) AS totalPrice
FROM order_item JOIN item
ON order_item.item_id = item.item_id
GROUP BY order_item.order_id;

SELECT shipment.order_id From shipment 
JOIN warehouse ON shipment.warehouse_id = warehouse.warehouse_id
WHERE warehouse.warehouse_city = 'Arica';

SELECT SUM(order_item.quantity * item.unit_price) AS totalPrice
From shipment JOIN order_item ON shipment.order_id = order_item.order_id
JOIN item ON order_item.item_id = item.item_id
WHERE shipment.warehouse_id = 5;

