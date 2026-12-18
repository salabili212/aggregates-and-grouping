USE northwind;


/*How many suppliers are there?  Use a query!*/
select COUNT(*)
FROM suppliers;

/*2. What is the sum of all the employee's salaries?*/
select SUM(Salary)
FROM employees;


/*3. What is the price of the cheapest item that Northwind sells? */
select MIN(UnitPrice)
from products;

/*4. What is the average price of items that Northwind sells?   */
select AVG(UnitPrice)
from products;

/*5. What is the price of the mmost expensive item that Northwind sells?   */
select MAX(UnitPrice)
From products;

/*6. What is the supplier ID of each supplier and the number of items they supply?
You can answer this query by only looking at the Products table.*/
SELECT SupplierID, COUNT(*) AS ProductCount
FROM products
GROUP BY SupplierID;


#7
SELECT CategoryID, AVG(UnitPrice) AS AveragePrice
FROM products
GROUP BY CategoryID;

#8
SELECT SupplierID, COUNT(*) AS ProductCount
FROM products
GROUP BY SupplierID
HAVING COUNT(*) >= 5;

#9
SELECT ProductID, ProductName, UnitPrice * UnitsInStock AS InventoryValue
FROM products
ORDER BY InventoryValue DESC, ProductName ASC;
