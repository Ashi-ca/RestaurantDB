

CREATE TABLE employee (
    employee_id INTEGER PRIMARY KEY,
    employee_name VARCHAR,
    employee_number VARCHAR,
    employee_email TEXT,
    employee_role TEXT
);
CREATE TABLE customer (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR,
    email VARCHAR,
    phone_number VARCHAR
);
CREATE TABLE menuItems (
    menu_item_id INTEGER PRIMARY KEY,
    item_name VARCHAR NOT NULL,
    category VARCHAR NOT NULL,
    price INTEGER NOT NULL
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    order_date DATE NOT NULL,

    FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id),

    FOREIGN KEY (employee_id)
        REFERENCES employee(employee_id)
);
CREATE TABLE orderDetails (
    order_detail_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    menuItems_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price INTEGER NOT NULL,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (menuItems_id)
        REFERENCES menuItems(menu_item_id)
);
INSERT INTO employee VALUES
(101, 'John Smith', '718-555-0101', 'john@example.com', 'Server'),
(9340, 'Celiza Pokhrel', '718-555-0102', 'celiza@example.com', 'Bartender'),
(909, 'Hailey Beiber', '718-555-0103', 'hailey@example.com', 'Hostess');
INSERT INTO customer VALUES
(1, 'Monica Geller', 'monica@example.com', '718-555-0104'),
(2, 'Rory Gilmore', 'rory@example.com', '718-555-0105'),
(3, 'Ashley Bing', 'ashley@example.com', '718-555-0106');
INSERT INTO menuItems VALUES
(101, 'Chicken Momo', 'Appetizer', 12),
(102, 'Chicken Fried Rice', 'Main Course', 15),
(103, 'Chow Mein', 'Main Course', 14),
(104, 'Mango Lassi', 'Beverage', 6),
(105, 'Spring Rolls', 'Appetizer', 8);
INSERT INTO orders VALUES
(201, 1, 101, '2026-12-13'),
(202, 2, 9340, '2026-12-14'),
(203, 3, 909, '2026-12-15');
INSERT INTO orderDetails VALUES
(301, 201, 101, 2, 12),
(302, 201, 104, 2, 6),
(303, 202, 102, 1, 15),
(304, 203, 103, 2, 14),
(305, 203, 101, 3, 12);

SELECT
    menuItems.item_name,
    SUM(orderDetails.quantity) AS total_sold
FROM menuItems
JOIN orderDetails
    ON menuItems.menu_item_id = orderDetails.menuItems_id
GROUP BY menuItems.menu_item_id, menuItems.item_name
ORDER BY total_sold DESC;
SELECT
    employee.employee_name,
    SUM(orderDetails.quantity * orderDetails.unit_price) AS total_sales
FROM employee
JOIN orders
    ON employee.employee_id = orders.employee_id
JOIN orderDetails
    ON orders.order_id = orderDetails.order_id
GROUP BY employee.employee_id, employee.employee_name
ORDER BY total_sales DESC;
SELECT
    customer.customer_name,
    SUM(orderDetails.quantity * orderDetails.unit_price) AS total_spent
FROM customer
JOIN orders
    ON customer.customer_id = orders.customer_id
JOIN orderDetails
    ON orders.order_id = orderDetails.order_id
GROUP BY customer.customer_id, customer.customer_name
ORDER BY total_spent DESC;