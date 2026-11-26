/*Question 1: INNER JOIN – Employees and Offices
Write an SQL query to retrieve the following information for all employees:
-firstName
-lastName
-email
-officeCode
-Use an INNER JOIN to combine the employees table with the offices table using the officeCode column.*/
USE sales;
SELECT
    employees.firstName,
    employees.lastName,
    employees.email,
    employees.officeCode
FROM employees
INNER JOIN offices
ON employees.officeCode = offices.officeCode;
/*Question 2: LEFT JOIN – Products and Product Lines
-Write an SQL query to retrieve the following information:
-productName
-productVendor
-productLine
-Use a LEFT JOIN to combine the products table with the productlines table using the productLine column.*/
SELECT
    products.productName,
    products.productVendor,
    productlines.productLine
FROM products
LEFT JOIN productlines
ON products.productLine = productlines.productLine;

/*Question 3: RIGHT JOIN – Customers and Orders
-Write an SQL query to retrieve the following information for the first 10 orders:
-orderDate
-shippedDate
-status
-customerNumber
-Use a RIGHT JOIN to combine the customers table with the orders table using the customerNumber column.*/
SELECT
    orders.orderDate,
    orders.shippedDate,
    orders.status,
    orders.customerNumber
FROM customers
RIGHT JOIN orders
ON customers.customerNumber = orders.customerNumber
LIMIT 10;