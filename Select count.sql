USE company;

SELECT * FROM department;  -- 6 рядків
SELECT * FROM employee;    -- 50 рядків
SELECT * FROM customer;    -- 100 рядків
SELECT * FROM product;     -- 120 рядків
SELECT * FROM invoice;     -- 366 рядків
SELECT * FROM orders;      -- 1000 рядків

SELECT 'department' AS table_name, COUNT(*) AS row_count FROM department
UNION ALL SELECT 'employee', COUNT(*) FROM employee
UNION ALL SELECT 'customer', COUNT(*) FROM customer
UNION ALL SELECT 'product',  COUNT(*) FROM product
UNION ALL SELECT 'invoice',  COUNT(*) FROM invoice
UNION ALL SELECT 'orders',   COUNT(*) FROM orders;
