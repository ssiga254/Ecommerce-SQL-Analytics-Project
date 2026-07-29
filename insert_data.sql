-- Customers

INSERT INTO customers VALUES
(1,'John','New York'),
(2,'Alice','Chicago'),
(3,'David','Dallas'),
(4,'Emma','Seattle'),
(5,'Michael','Boston');

-- Products

INSERT INTO products VALUES
(101,'Laptop','Electronics',1000),
(102,'Phone','Electronics',800),
(103,'Headphones','Accessories',100),
(104,'Keyboard','Accessories',50),
(105,'Monitor','Electronics',300);

-- Orders

INSERT INTO orders VALUES
(1001,1,101,'2025-01-05',1),
(1002,2,102,'2025-01-10',2),
(1003,3,103,'2025-01-12',3),
(1004,4,104,'2025-01-15',2),
(1005,5,105,'2025-01-18',1),
(1006,1,102,'2025-02-05',1),
(1007,2,103,'2025-02-10',4),
(1008,3,104,'2025-02-12',3),
(1009,4,105,'2025-02-15',2),
(1010,5,101,'2025-02-18',1);
