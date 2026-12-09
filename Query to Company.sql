USE company;

SELECT
    *
FROM
    employee;
    
SELECT
    employee_id,
    user_name,
    first_name,
    last_name,
    position
FROM
    employee;

SELECT
    employee_id,
    user_name,
    first_name,
    last_name,
    position
FROM
    employee
LIMIT 7;


SELECT DISTINCT
    position
FROM
    employee;

SELECT DISTINCT
    position
FROM
    employee
ORDER BY
    position ASC;

SELECT DISTINCT
    position
FROM
    employee
ORDER BY
    position DESC;

SELECT
    employee_id,
    user_name,
    first_name,
    last_name,
    position,
    employment_date
FROM
    employee
WHERE
    position = 'Seller'
ORDER BY
    employment_date ASC;

SELECT
    employee_id,
    user_name,
    first_name,
    last_name,
    position,
    employment_date
FROM
    employee
WHERE
    (
        position = 'Seller'
        OR
        position = 'Consultant'
    )
    AND
    employment_date > '2013-01-01'
ORDER BY
    employment_date DESC;

SELECT
    last_name,
    first_name,
    position,
    employment_date
FROM
    employee
WHERE
    (
        position LIKE 'Seller'
        OR
        position IN ('Senior Consultant', 'Consultant')
    )
    AND
    employment_date > '2013-01-01'
ORDER BY
    employment_date DESC;

SELECT
    last_name,
    first_name,
    position,
    employment_date
FROM
    employee
WHERE
    (
        position LIKE 'S_____'
        OR
        (
            position LIKE '%Consultant'
            AND
            position NOT LIKE 'A%'
        )
    )
    AND
    employment_date > '2013-01-01'
ORDER BY
    employment_date DESC;

SELECT
    employee_id,
    last_name,
    first_name,
    position,
    manager_id,
    department_id
FROM
    employee
WHERE
    manager_id IS NULL
    OR
    department_id IS NOT NULL
ORDER BY
    manager_id ASC;

SELECT
    last_name,
    first_name,
    position,
    employment_date,
    bonus
FROM
    employee
WHERE
    bonus IS NOT NULL
    AND
    employment_date BETWEEN '2016-01-01' AND '2016-12-31'
ORDER BY
    last_name ASC;

SELECT
    last_name,
    first_name,
    position,
    CASE
        WHEN position = 'Senior Consultant'                   THEN 'Can Sales, Consulting and Lead'
        WHEN position IN ('Senior Consultant', 'Consultant')  THEN 'Can Sales and Consulting'
        WHEN position LIKE 'Assistant Consultant'             THEN 'Can only Consulting'
        WHEN position LIKE 'Seller'                           THEN 'Can only Sale'
        ELSE 'Service Roles'
    END AS 'Relation to Customer'
FROM
    employee
ORDER BY
    last_name;

SELECT
    last_name       AS `Last Name`,
    first_name      AS `First Name`,
    position        AS Title,
    employment_date AS `Hire Date`
FROM
    employee;

SELECT
    *
FROM
    customer
ORDER BY
    last_name ASC;

SELECT DISTINCT
    manufacture
FROM
    product
ORDER BY
    manufacture ASC;

SELECT
    product_name,
    manufacture,
    category,
    product_type,
    price
FROM
    product
WHERE
    manufacture = 'DELL'
ORDER BY
    product_name ASC;

SELECT
    first_name,
    last_name,
    genger AS gender,
    birth_date,
    phone_number
FROM
    customer
WHERE
    genger = 'F'
    AND
    birth_date BETWEEN '1990-01-01' AND '2000-12-31'
ORDER BY
    last_name ASC;
    
SELECT
    *
FROM
    product
WHERE
    category = 'NOTEBOOK'
    AND
    amount > 0
    AND
    (
        product_description LIKE '%512GB%'
        OR
        product_description LIKE '%512 GB%'
        OR
        product_description LIKE '%512SSD%'
    );

SELECT
    *
FROM
    product
WHERE
    category IN ('NOTEBOOK', 'Desktops')
    AND
    amount > 0
    AND
    (
        product_description LIKE '%512GB%'
        OR product_description LIKE '%512 GB%'
        OR product_description LIKE '%512SSD%'
        OR product_description LIKE '%1TB%'
        OR product_description LIKE '%1 TB%'
    )
ORDER BY
    category,
    product_name;

SELECT
    *
FROM
    invoice
WHERE
    customer_id IS NULL
ORDER BY
    transaction_moment;
