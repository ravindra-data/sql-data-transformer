-- PROJECT :- DATA TRANSFORMER. 

-- CREATE DATABASE
CREATE DATABASE data_transformer;
USE data_transformer;

-- =======================================================================================================
-- CREATE TABLE CUSTOMERS.
CREATE TABLE customers(
	CustomerID INT PRIMARY KEY,
    First_name VARCHAR(10) NOT NULL,
    Last_name VARCHAR(10) NOT NULL,
    Email VARCHAR(40) NOT NULL,
    Registration_date DATE 
);

INSERT INTO customers
(CustomerID, First_name, Last_name, Email, Registration_date)
VALUES
(101, 'Ravindra','Kumar','pantherblack078@gmail.com', '2025-06-30'),
(102, 'Jyotika', 'Kumari', 'jyotikakumari0206@gmail.com', '2025-05-07'),
(103, 'Sudhir', 'Jadeja', 'sudhirsinhj012@gmail.com', '2024-09-27'),
(104, 'Paul', 'David', 'pauldavid11@gmail.com', '2025-11-11'),
(105, 'Bhargav', 'prajapati', 'bhargavprajapati89@gmail.com', '2026-01-06');

-- =========================================================================================================
-- CREATE TABLE ORDERS.
CREATE TABLE orders(
	OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    Order_date DATE NOT NULL,
    Total_amount DECIMAL(10,2) NOT NULL
);

INSERT INTO orders 
(CustomerID, Order_date, Total_amount)
VALUES
(101, '2025-10-25', 500.25),
(102, '2025-10-25', 125.05),
(101, '2025-11-11', 777.10),
(103, '2024-12-22', 120.11),
(105, '2026-01-20', 650);

-- ===========================================================================================================
-- CREATE TABLE EMPLOYEES.
CREATE TABLE employees(
	employeeID INT PRIMARY KEY,
    firstname VARCHAR(20) NOT NULL,
    lastname VARCHAR(20) NOT NULL,
    department VARCHAR(20) NOT NULL,
    hiredate DATE,
    salary INT
);

INSERT INTO employees
(employeeID, firstname, lastname, department, hiredate, salary)
VALUES
(1, 'Aman', 'singh', 'HR', '2023-05-10', 65000),
(2, 'Sharleen', 'sharma', 'IT', '2023-08-13', 58000),
(3, 'Rajeh', 'tawar', 'MANAGER', '2022-10-11', 80000);

-- =============================================================================================================
-- SHOW ALL RECORDS FROM ALL TABLES.

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM employees;

-- =============================================================================================================
-- JOINS QUERY :- INNER, LEFT, RIGHT, FULL JOINS.

-- 1. INNER JOIN. 
SELECT 
	o.CustomerID, 
    c.First_name,
    o.Order_date, 
    o.Total_amount
FROM orders o
INNER JOIN customers c 
	ON o.CustomerID = c.CustomerID;

-- 2. LEFT JOIN.
SELECT 
	c.CustomerID, 
	c.First_name, 
    o.Order_date, 
    o.Total_amount
FROM customers c 
LEFT JOIN orders o 
	ON c.CustomerID = o.CustomerID; 

-- 3. RIGHT JOIN. 
SELECT 
	o.OrderID,
    c.CustomerID,
    c.First_name,
    o.Total_amount
FROM orders o
RIGHT JOIN customers c
	ON o.CustomerID = c.CustomerID;

-- 4. FULL JOIN (UNION).
SELECT 
    c.CustomerID,
    c.First_name,
    o.Order_date,
    o.Total_amount
FROM customers c
LEFT JOIN orders o
    ON c.CustomerID = o.CustomerID

UNION

SELECT 
    c.CustomerID,
    c.First_name,
    o.Order_date,
    o.Total_amount
FROM orders o
RIGHT JOIN customers c
    ON o.CustomerID = c.CustomerID;
    
-- ===============================================================================================================
-- 5. SUBQUERY . 
SELECT 
	c.CustomerID,
    c.First_name,
    o.Total_amount
FROM customers c
JOIN orders o 
	ON c.CustomerID = o.CustomerID
WHERE o.Total_amount > 
	(SELECT AVG(Total_amount)
	FROM orders
);

-- 6. SUBQUERY .
SELECT * 
FROM  employees
WHERE salary > 
	(SELECT AVG(salary) 
	 FROM employees
);

-- ===============================================================================================================
-- 7. EXTRACT YEAR AND MONTH FROM ORDER_DATE.
SELECT
	OrderID,
    YEAR(Order_date) AS OrderYear,
    MONTH(Order_date) AS OrderMonth
FROM orders;

-- ================================================================================================================
-- 8. DIFFERENCE B/W ORDER DATE AND CURRENT DATE.
SELECT 
	OrderID,
    DATEDIFF(CURDATE(), Order_date) AS gap_between
FROM orders;

-- ==================================================================================================================
-- 9. FORMAT ORDERDATE TO READABLE (DD-MM-YY).
SELECT
	OrderID,
    DATE_FORMAT(Order_date, '%d-%m-%y') AS Format_date
FROM orders;

-- ==================================================================================================================
-- 10. CONCATE FIRSTNAME AND LASTNAME TO FORM FULLNAME.
SELECT
	CustomerID,
    CONCAT(First_name,' ',Last_name) AS Full_name
FROM customers;

-- ==================================================================================================================
-- 11. REPLACE STRING.
SELECT 
    First_name,
    REPLACE(First_name, 'Sudhir', 'sudhirsinh') AS Change_name
FROM customers;

-- =================================================================================================================
-- 12. CONVERT FIRSTNAME INTO UPPERCASE AND LASTNAME INTO LOWERCASE.
SELECT 
	UPPER(First_name),
    LOWER(Last_name)
FROM customers;

-- ================================================================================================================
-- 13. TRIM EXTRA SPACE FROM EMAIL.
SELECT 
	TRIM(Email) AS Trim_email
FROM customers;

-- ===============================================================================================================
-- 14. CALCULATE RUNNING TOTAL OF TOTAL AMOUNT FOR EACH ORDER.
SELECT 
	OrderID,
    Total_amount,
    SUM(Total_amount) 
    OVER (ORDER BY OrderID) AS Running_total
FROM orders;

-- ================================================================================================================
-- 15. RANK ORDER BASED ON TOTALAMOUNT USING RANK().
SELECT
	OrderID,
    Total_amount,
    RANK() OVER(ORDER BY Total_amount DESC) AS rank_amount
FROM orders;

-- ==================================================================================================================
-- 16. ASSIGN A DISCOUNT BASED ON TOTALAMOUNT IN ORDERS (1000:10% OFF, 500:5% OFF).
SELECT 
    OrderID,
    CustomerID,
    Total_amount,
CASE
	WHEN Total_amount >= 1000 THEN '10% OFF'
	WHEN Total_amount >= 500 THEN '5% OFF'
	ELSE 'No Discount'
END AS Discount
FROM orders;

-- =================================================================================================================
-- 17. CATEGORIES EMPLOYEES SALARIES AS HIGH,MEDIUM OR LOW.
SELECT 
    employeeID,
    firstname,
    salary,
    CASE
        WHEN salary >= 75000 THEN 'HIGH'
        WHEN salary BETWEEN 60000 AND 75000 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS Salary_Category
FROM employees;
