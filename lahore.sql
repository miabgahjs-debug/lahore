CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);
INSERT INTO Customers (customer_id, customer_name)
VALUES
(1, 'Alice'),
(2, 'Bob');
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
INSERT INTO Orders (order_id, customer_id, order_date)
VALUES
(101, 1, '2026-03-01'),
(102, 2, '2026-03-02'),
(103, 1, '2026-03-03'),
(104, 2, '2026-03-04');
CREATE TABLE Shipping (
    tracking_id INT PRIMARY KEY,
    order_id INT,
    delivery_status VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
INSERT INTO Shipping (tracking_id, order_id, delivery_status)
VALUES
(999, 101, 'Shipped'),
(1000, 103, 'Delivered');