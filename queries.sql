-- Create customers table
CREATE TABLE customers (
customer_id INT,
name VARCHAR(50),
email VARCHAR(50)
);

-- Create tickets table
CREATE TABLE tickets (
ticket_id INT,
customer_id INT,
issue VARCHAR(100),
status VARCHAR(20),
priority VARCHAR(20)
);

-- Find all open tickets
SELECT * FROM tickets WHERE status = 'open';

-- Count tickets by priority
SELECT priority, COUNT(*)
FROM tickets
GROUP BY priority;

-- Join customers and tickets
SELECT c.name, t.issue, t.status
FROM customers c
JOIN tickets t ON c.customer_id = t.customer_id;
