CREATE TABLE orders (
    order_id BIGINT NOT NULL,
    customer_name VARCHAR(100),
    order_date DATE NOT NULL,
    amount NUMERIC(10,2)
)
PARTITION BY RANGE (order_date);


CREATE TABLE orders_jan2026
PARTITION OF orders
FOR VALUES FROM ('2026-01-01') TO ('2026-02-01');

CREATE TABLE orders_feb2026
PARTITION OF orders
FOR VALUES FROM ('2026-02-01') TO ('2026-03-01');

CREATE TABLE orders_mar2026
PARTITION OF orders
FOR VALUES FROM ('2026-03-01') TO ('2026-04-01');

INSERT INTO orders
(order_id, customer_name, order_date, amount)
VALUES
(1, 'Arun', '2026-01-10', 1500),
(2, 'Arjun', '2026-01-15', 2000),
(3, 'Kumar', '2026-02-05', 2500),
(4, 'Ravi', '2026-02-18', 1800),
(5, 'Priya', '2026-03-08', 3000),
(6, 'Divya', '2026-03-20', 2200);

INSERT INTO orders
(order_id, customer_name, order_date, amount)
SELECT
    gs,
    'Customer_' || gs,
    DATE '2026-01-01' + ((gs - 7) % 90)::INTEGER,
    (random() * 10000)::NUMERIC(10,2)
FROM generate_series(7, 1000006) AS gs;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT
    tableoid::regclass AS partition_name,
    COUNT(*) AS total_records
FROM orders
GROUP BY tableoid;

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE order_date >= '2026-02-01'
AND order_date < '2026-03-01';

EXPLAIN ANALYZE
SELECT *
FROM orders;

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE order_date = '2026-02-15';



