SELECT TOP (1000) [id]
      ,[first_name]
      ,[country]
      ,[score]
  FROM [MyDatabase].[dbo].[customers]

USE MyDatabase;
GO
  SELECT *
  FROM customers;
-- DATA QUERY LANGUAGE 
-- WHERE (FILTER CONDITIONS PRACTICE QUESTIONS)

--1	Maria	Germany	350
--2	John	USA	900
--3	Georg	UK	750
--4	Martin	Germany	500
--5	Peter	USA	0

--Write a query to find all details of the customer whose id is 3

 SELECT *  
 FROM customers
 WHERE id = 3;

--Find all customers who have a score of 500 or more
 
  SELECT *
  FROM customers 
  WHERE score >= 500; 

--List all customers whose score is less than 500.

SELECT *
FROM customers
WHERE score <500;

--RETRIEVE CUSTOMERS WITH A SCORE NOT EQUAL TO 0

SELECT * 
FROM customers
WHERE score >0;

--RETRIEVE CUSTOMERS FROM GERMANY

SELECT *
FROM customers
WHERE country = 'GERMANY';

--RETRIEVE FIRST_NAME AND SCORE FROM GERMANY

SELECT 
first_name,
score, 
id
FROM customers
WHERE country = 'GERMANY';

--ORDER BY (SORTING PRACTICE QUESTIONS)

--Ascending Numerical: Write a query to list all customers ordered by their score from lowest to highest.

SELECT *
FROM customers
ORDER BY score ASC;

--Descending Numerical: Write a query to retrieve all customers ordered by their score from highest to lowest.

SELECT *
FROM customers
ORDER BY score DESC;

--Alphabetical Sorting: Retrieve all customers in alphabetical order (A to Z) by their first_name.

SELECT *
FROM customers
ORDER BY first_name;

--Reverse Alphabetical: Display all customers ordered by their country in reverse alphabetical order (Z to A)

SELECT *
FROM customers
ORDER BY country DESC;

--WHERE AND ORDER BY COMBINING 

--Find all customers from Germany and order them by score in descending order

SELECT *
FROM customers
WHERE country = 'GERMANY'
ORDER BY score DESC;

--Retrieve all customers with a score greater than 400, sorted by their first_name alphabetically.

SELECT *
FROM customers
WHERE score > 400
ORDER BY first_name ASC;

--Select all customers who are not from the USA, ordered by score from lowest to highest.   

SELECT *
FROM customers
WHERE country != 'USA'
ORDER BY score ASC;

--Find all customers with a score strictly greater than 400, sorted by score from highest to lowest

SELECT *
FROM customers
WHERE score > 400
ORDER BY SCORE DESC;

--Retrieve all customers from the USA, sorted alphabetically (A to Z) by their first_name.

SELECT *
FROM customers
WHERE country = 'USA'
ORDER BY first_name ASC;

--Find all customers from Germany who have a score under 600, sorted by their id in descending order.

SELECT *
FROM customers
WHERE country = 'GERMANY' AND score <600
ORDER BY id DESC;

--Select all customers who are either from the UK OR have a score equal to 0, ordered by score from lowest to highest.

SELECT * 
FROM customers 
WHERE country = 'UK' OR score = 0 
ORDER BY score ASC;

--Retrieve all customers located in Germany or USA. Order the results by country alphabetically (A to Z), and within each country, sort by score from highest to lowest.

SELECT * 
FROM customers 
WHERE country IN ('GERMANY','USA')
ORDER BY country ASC,SCORE DESC; 

--Find all customers with a score between 300 and 800, sorted by first_name in reverse alphabetical order (Z to A).

SELECT *
FROM customers
WHERE score BETWEEN 300 AND 800
ORDER BY first_name DESC;

--Select all customers who are not from Germany, ordered first by country (A to Z) and second by first_name (A to Z).





--Select all customers who are not from Germany, ordered first by country (A to Z) and second by first_name (A to Z).

SELECT *
FROM customers
WHERE country != 'GERMANY'
ORDER BY country, first_name ASC;

/* GROUP BY CLAUSE
AGGREGATION FUNCTION - COUNT(),SUM(),AVG(),MIN(),MAX()
*/

-- Find the total score of each country

SELECT 
country,
SUM (score)
FROM customers
GROUP BY country;

--Write a query to find the total number of customers in each country

SELECT 
country,
SUM(id) as total_customers
from customers
group by country;

--Calculate the average score for each country

SELECT 
country,
AVG(SCORE)
FROM customers
GROUP BY country;

--Find the highest (maximum) score in each country

SELECT 
country,
MAX(SCORE)
FROM customers
GROUP BY country;

--Calculate the total sum of score points for each country

SELECT 
country,
SUM (score)
FROM customers
GROUP BY country;

--Count how many customers have a score strictly greater than 0 in each country

SELECT 
    
    country, 
    COUNT (ID) AS ACTIVE_CUSTOMERS
FROM customers
WHERE score >0
GROUP BY country;

--Calculate the average score for customers in each country, but only include customers with a score of at least 400.

SELECT 
    country,
    AVG (SCORE) AS AVG_SCORE

FROM customers
WHERE score >= 400
GROUP BY country;

-- List each country along with its total customer count, ordered by the customer count from highest to lowest.

SELECT 
country,
COUNT(ID)

FROM customers
GROUP BY country
ORDER BY COUNT(ID) DESC;


--Find the average score for each country, sorted alphabetically by country name.

SELECT 
    country,
    AVG (SCORE)


FROM customers
GROUP BY country
ORDER BY country ASC

-- HAVING CLAUSE
/* FIND THE AVERAGE SCORE OF EACH COUNTRY CONSIDERING ONLY CUSTOMERS WITH A SCORE NOT EQUAL TO 0 AND 
RETURN ONLY THOSE COUNTRIES WITH AN AVERAGE OF SCORE OF GREATER THAN 430 */

SELECT 
    country,
    AVG (score)

FROM customers
WHERE score ! = 0
GROUP BY  country
HAVING AVG (SCORE) >430;

--Write a query to find countries that have strictly more than 1 customer.

SELECT 
    country,
    COUNT (id)
FROM customers
--WHERE COUNT (id) >1; - this code is wrong bcz either we can find the count or group the country so having clause will be apply
group by country
having COUNT (id) >1;

--Find all countries where the average score is strictly greater than 500.

SELECT 
    country,
    AVG (score)
FROM customers
group by country
having AVG (score) >500;

--Retrieve countries where the total sum of scores is at least 800.

SELECT 
    country,
    SUM (SCORE)

FROM customers
GROUP BY country
HAVING SUM (SCORE) > 800;

--Find countries where even the lowest score (MIN) is greater than 100.
SELECT 
    country,
    MIN (SCORE)

FROM customers
GROUP BY country
HAVING MIN (SCORE) >100;

/* Exclude customers with a score of 0 first (WHERE). 
Then, group by country and return only those countries with an average score greater than 450 (HAVING).
*/

SELECT 
    country,
    AVG (score)

FROM customers
WHERE score > 0
GROUP BY country
HAVING AVG (score) >450;

--Exclude customers from the UK. Then, group by country and find countries with a total score greater than 800

SELECT 
    country,
    SUM (score)

FROM customers
WHERE country !='UK'
GROUP BY country
HAVING SUM (score)>800;


--Find countries with more than 1 customer. Display the country and its average score, sorted by the average score from highest to lowest.

SELECT 
    country,
    AVG (score) as avg_score
FROM customers
group by country
having COUNT (country) > 1
order by avg(score)desc;


-- Find countries where the maximum score is 750 or higher, ordered alphabetically by country name.

SELECT 
    country,
    score

FROM customers
where score >= 750
order by country asc;

--DISTINCT CLAUSE

-- unique list of all country

SELECT distinct 
    country
    
FROM customers;

--top clause

-- retrieve only 3 country

SELECT TOP 3 *
    
FROM customers;
 
-- RETRIEVE THE TOP 3 CUSTOMERS WITH THE HIGHEST SCORE

SELECT TOP 3 
    first_name,
    score
    
FROM customers
order by score desc

--PRACTICE QUESTION BY COMBINING ALL CLAUSES

--Write a query to return a list of all unique countries in the table, sorted alphabetically.

SELECT DISTINCT TOP 3
    country

FROM customers
ORDER BY country ASC

--Retrieve the top 2 highest-scoring customers in the entire table.

SELECT TOP 2 
    first_name,
    score 
FROM customers
order by score desc

--Retrieve the top 2 unique scores from the table, ordered from highest to lowest

SELECT DISTINCT TOP 2
    score
FROM customers
ORDER BY score desc

--Find all unique countries of customers who have a score greater than 400, ordered in reverse alphabetical order (Z to A)

SELECT DISTINCT 
    country,
    score

FROM customers
WHERE score >400
ORDER BY country DESC;

--Retrieve the top 2 customers who are not from the USA, sorted by their score in descending order.

SELECT TOP 2
    score

FROM customers
WHERE country ! = 'USA'
ORDER BY score desc;


/* Exclude customers with a score of 0 first (WHERE).Then, calculate the average score for each country (GROUP BY).
Keep only countries where the average score is 500 or higher (HAVING). 
Sort the results by average score from highest to lowest (ORDER BY) and display only the top 1 country (TOP / LIMIT)

*/

SELECT TOP 1
    
    AVG (score) as AVG_SCORE

FROM customers
WHERE score > 0
group by country
HAVING AVG(score) >= 500
ORDER BY AVG_SCORE desc

/* Find the total sum of scores for each country, considering only customers with a score of at least 350. 
Keep only countries whose combined score exceeds 800.
Display the top 2 countries ordered by their total score in descending order.
*/

SELECT top 2
    country,
    SUM(score)
    

FROM customers
WHERE score >= 350
group by country
having SUM(score) > 800
order by country desc

/*Count how many distinct customer names exist per country for customers with a score greater than 100
Display only countries with more than 1 such customer, sorted by country name alphabetically, limited to 1 result.
*/

--DATA DEFINATION LANGUAGE - CREATE,ALTER,DROP CREATE TABLE (COLUMN_NAME, DATATYPE, CONSTRANT)


-- CREATE A NEW TABLE CALLED PERSONS WITH COLUMNS: ID,PERSON_NAME,BIRTH_DATE,PHONE 
CREATE TABLE PERSONS (
    ID INT NOT NULL,
    PERSON_NAME VARCHAR(50) NOT NULL,
    BIRTH_DATE DATE,
    PHONE_NUMBER VARCHAR(15) NOT NULL,
    CONSTRAINT PK_PERSONS PRIMARY KEY (ID)  --THIS IS STANDRAD FORMAT TO MAINTAINT ANY PRIMARY,FOREIGN KEY AT LAST AFTER DEFINE SCHEMA
)

-- FOR CHANGE IN TABLE 

ALTER TABLE PERSONS
ADD EMAIL_ID VARCHAR(50) NOT NULL

-- FOR DROP COLUMN
ALTER TABLE PERSONS
DROP COLUMN PHONE_NUMBER

-- FOR DROP TABLE

DROP TABLE PERSONS

-- DML Language 

-- insert column

SELECT *

FROM customers

INSERT INTO customers (id,first_name,country,score)
values (6,'Anna','USA',NULL),(7,'Sam',NULL,100),(8,'USA','Max',NULL),(9,'Andreas','Germany',NULL);

INSERT INTO customers(id,first_name)
values (10,'Sahra')

-- step to insert data from source table (customers) to target table (persons)

insert into PERSONS (ID,PERSON_NAME,BIRTH_DATE,PHONE_NUMBER)
SELECT 
    id,
    first_name,
    null,
    'unknown'
from customers;

SELECT *
FROM PERSONS;

--CHANGE THE SCORE OF CUSTOMERS 10 TO 0 AND UPDATE THE COUNTRY TO UK
UPDATE customers
SET score = 10,
    country = 'UK'
WHERE id = 10;

UPDATE customers
SET score = 0
    
WHERE id = 10;



SELECT *
FROM customers;

--UPDATE ALL CUSTOMERS WITH A NULL SCORE BY SETTINGS THEIR SCORE TO 0

UPDATE customers
    SET score = 0
    WHERE score IS NULL


SELECT *
FROM customers
WHERE score IS NULL

--UPDATE ALL DATA IN CUSTOMERS TABLE ID > 5

DELETE FROM customers
WHERE id > 5;

SELECT *
FROM customers
WHERE id > 5;

-- TRUNCATE (FAST DELETE ALL DATA) / DELETE(FULL DATA BUT TAKE MORE TIME)
-- DELETE DATA OF PERSONS TABLE

TRUNCATE TABLE PERSONS;


SELECT *
FROM PERSONS;

--DQL COMPARISON OPERATOR (TYPES OF WHERE CLAUSE)

--RETRIEVE ALL CUSTOMERS FROM GERMANY
-- 1st "=" operator if two values are equal
SELECT * 

FROM customers
WHERE country = 'Germany';

--2nd "<> !=" operator if two value are not equal
-- RETRIEVE ALL CUSTOMERS WHOE ARE NOT FROM GERMANY
SELECT *
FROM customers
--WHERE country <> 'Germany';
WHERE country != 'Germany';

--3rd ">" operator if a value is greater then another values
--RETRIEVE ALL CUSTOMER WITH A SCORE GREATER THAN 500.

SELECT *

FROM customers 
WHERE score > 500;

--4TH ">=" if a value is greater than or equal to another value
--RETRIEVE ALL CUSTOMER WITH A SCORE of 500 or more.

SELECT *

FROM customers
WHERE score >= 500;

--5TH "<" IF A VALUE IS LESS THEN ANOTHER VALUE 
--RETRIEVE ALL CUSTOMER WITH A SCORE LESS THEN 500.

SELECT *
FROM customers
WHERE score < 500;

--6TH "<=" IN CASE VALUE IS LESS THEN OR EQUAL TO 500.
----RETRIEVE ALL CUSTOMER WITH A SCORE LESS THEN OR EQUAL TO 500.

SELECT *
FROM customers
WHERE score <= 500;

--DQL LOGICAL OPERATOR (TYPES OF WHERE CLAUSE)
-- 1ST AND OPERATOR - ALL CONDITION MUST BE TRUE

--RETRIEVE ALL CUSTOMERS WHO ARE FROM USA AND HAVE SCORE GREATER THAN 500.

SELECT * 

FROM customers
WHERE country = 'USA' AND score > 500;

-- 2ND OR OPERATOR - ONLY ONE CONDITION MUST BE TRUE 
--RETRIEVE ALL CUSTOMERS WHO ARE EITHER FROM USA OR HAVING SCORE GREATER THAN 500.

SELECT *

FROM customers
WHERE country = 'USA' OR score > 500;

-- 3RD NOT OPERATOR - (REVERSE) EXCLUDE MATCHING VALUES
--RETRIEVE ALL CUSTOMERS WITH A SCORE NOT LESS THAN 500.

SELECT *
FROM customers
WHERE NOT score < 500;

--DQL RANGE OPERATOR (TYPES OF WHERE CLAUSE)

--BETWEEN OPERATOR 
--RETRIEVE ALL CUSTOMERS WHOSE SCORE FALLS IN THE RANGE 100 AND 500.

SELECT *
FROM customers
WHERE score BETWEEN 100 AND 500

--DQL MEMBERSHIP OPERATOR (TYPES OF WHERE CLAUSE)

--IN OPERATOR CHECK IF A VALUE EXISTS IN A LIST
--RETRIEVE ALL CUSTOMERS FROM EITHER GERMANY OR USA

SELECT *
FROM customers
WHERE country IN ('Germany','USA')

--NOT IN OPERATOR CHECK IF A VALUE EXISTS IN A LIST

SELECT *
FROM customers
WHERE country NOT IN ('Germany','USA')

--DQL SEARCH OPERATOR ,SEARCH FOR A PATTERN IN TEXT (TYPES OF WHERE CLAUSE)
--LIKE OPERATOR 

--FIND ALL CUSTOMERS WHOSE FIRST NAME START WITH 'M'

SELECT *
FROM customers 
WHERE first_name like 'M%'

--FIND ALL CUSTOMERS WHOSE FIRST NAME START WITH 'M'
SELECT *
FROM customers 
WHERE first_name like '%N'

--FIND ALL CUSTOMERS WHOSE FIRST NAME CONTAIN R

SELECT *
FROM customers 
WHERE first_name like '%R%'

--FIND ALL CUSTOMERS WHOSE FIRST NAME HAS 'R' IN THE THIRD POSITION

SELECT *
FROM customers
WHERE first_name like '__r%'

--PRACTICE QUESTION OF WHERE CLAUSE
--COMPARISON OPERATOR 
--Write a query to find all customers with a score of 500 or higher

SELECT *

FROM customers
WHERE score >= 500;

--Find all customers who are not located in Germany.

SELECT *

FROM customers
WHERE country <> 'GERMANY'

--Retrieve all customers whose id is strictly less than 4

SELECT * 

FROM customers
WHERE id < 4;

--LOGICAL OPERATOR 
--Retrieve all customers from Germany who also have a score of at least 400.

SELECT *

FROM customers
WHERE country = 'GERMANY' AND score >=400;

--Find all customers who are either from the USA OR have a score greater than 700
    
SELECT *

FROM customers
WHERE country = 'USA' OR score > 700;

--Retrieve all customers who are NOT from the USA AND do NOT have a score of 0.

SELECT *

FROM customers
WHERE NOT country = 'USA' AND NOT score = 0;

--RANGE OPERATOR
--Select all customers whose score falls between 350 and 750 (inclusive).

SELECT *
FROM customers
WHERE score BETWEEN 350 AND 750

--Retrieve all customers whose score is NOT BETWEEN 400 and 800

SELECT *
FROM customers
WHERE score NOT BETWEEN 400 AND 800

--MEMBERSHIP OPERATOR
--Select all customers whose country is either Germany or UK using the IN operator.

SELECT *

FROM customers
WHERE country IN ('GERMANY','USA')

--Retrieve all customers whose country is NOT IN the list ('USA', 'UK')

SELECT *

FROM customers
WHERE country NOT IN ('USA','UK')

--PATTERN SEARCH OPERATOR

--Find all customers whose first_name starts with the letter 'M'

SELECT *
FROM customers
WHERE first_name LIKE 'M%'

--Find all customers whose first_name ends with the letter 'g'

SELECT *
FROM customers
WHERE first_name LIKE '%G'

--Retrieve all customers whose first_name contains exactly 4 characters (Hint: Use four underscore wildcards ____)

SELECT *
FROM customers
WHERE first_name LIKE '____'

--Retrieve all customers whose first_name does NOT contain the letter 'a'.   


SELECT *
FROM customers
WHERE first_name NOT LIKE '%A%'

--SQL JOIN BASICS
-- SET AND JOINS
-- JOIN TABLES

-- 1ST NO JOIN BASICS OF JOIN 
SELECT *
FROM customers;

SELECT *
FROM orders;

--2ND INNER JOIN BASIC ONLY MATCHING DATA

-- GET ALL CUSTOMERS ALONG WITH THEIR ORDER, BUT ONLY FOR CUSTOMERS WHO HAE PLACED AN ORDER.

SELECT 
    id,
    first_name,
    order_id,
    sales

FROM customers 
INNER JOIN orders 
ON id = customer_id;

--Write a query to retrieve all columns from both customers and orders for customers who have placed an order.

SELECT *

FROM customers
INNER JOIN orders
ON id = customer_id;

--Using aliases (c for customers and o for orders), retrieve id, first_name, order_id, and sales for all matching records.

SELECT 
    c.id,
    c.first_name,
    o.order_id,
    o.sales
FROM customers as c
INNER JOIN orders as o
ON id = customer_id;

--Retrieve first_name, country, order_id, and sales for customers whose order sales are strictly greater than 15.

SELECT 
    c.first_name,
    c.country,
    o.order_id,
    o.sales
FROM customers as c
INNER JOIN orders as o
ON id = customer_id
where o.sales > 15;

--Display first_name, order_id, order_date, and sales for matching customers who are not from Germany, sorted by sales from highest to lowest.

SELECT 
    c.first_name,
    o.order_id,
    o.order_date,
    o.sales
FROM customers as c
INNER JOIN orders as o
ON id = customer_id
where country != 'Germany'
order by o.sales desc;

--Retrieve first_name, score, order_id, and sales for all customers with orders, ordered by score in descending order.

SELECT 
    c.first_name,
    c.score,
    o.order_id,
    o.sales
FROM customers as c
INNER JOIN orders as o
ON id = customer_id
order by c.score desc;


--Calculate the total sales (SUM) for each country among customers who placed orders.

SELECT 
    C.country,
    SUM(O.Sales) as total_sales
FROM customers AS C
INNER JOIN orders AS O
ON id = customer_id
group by C.country;

--Display each matching customer's first_name along with their total number of orders (COUNT).

SELECT 
    C.first_name,
    COUNT(O.sales) as Sales_Orders
    
FROM customers as C
inner join orders as O
ON C.id = O.customer_id
group by first_name;

--Find the total sales per country, keeping only countries where total sales are 20 or higher, ordered by total sales from highest to lowest.

SELECT 
    C.country,
    SUM (O.sales) as Total_Sales
FROM customers as C
inner join orders as O
on C.id = O.customer_id
where O.sales >= 20
group by country
order by SUM (O.Sales) desc;

--2ND LEFT JOIN BASIC ONLY MATCHING DATA

-- get all customers along with their order, including those without orders.

SELECT 
    C.id,
    C.first_name,   
    C.country,
    C.score,
    O.sales
FROM customers as C
left join orders as O
on C.id = O.customer_id;

/* Write a query to retrieve all columns from both customers and orders so that every customer is displayed,
whether they placed an order or not. */


SELECT *


FROM customers as C
left join orders as O
on C.id = O.customer_id;

--Using aliases (c for customers and o for orders), retrieve id, first_name, country, order_id, and sales for all customers.

SELECT 
    C.id,
    C.first_name,
    C.country,
    O.order_id,
    O.sales

FROM customers as C
left join orders as O
on C.id = O.customer_id;

--Find all customers who have never placed an order (Hint: check where o.order_id IS NULL).

SELECT 
    C.first_name,
   
    O.order_id,
    O.sales

FROM customers as C
left join orders as O
on C.id = O.customer_id
where O.order_id is null;

--Retrieve all customers from Germany who have not placed any orders.

SELECT 
    C.first_name,
    C.country,
    sales
    
FROM customers as C
left join orders as O
on C.id = O.customer_id
where O.order_id is null

/* Retrieve first_name, country, score, order_id, and sales for all customers with a score greater than 300,
sorted by sales from highest to lowest.*/


SELECT 
    C.first_name,
    C.country,
    C.score,
    O.order_id,
    O.sales

FROM customers as C
INNER JOIN orders AS O
ON C.id = O.customer_id
WHERE C.score > 300;

--Display first_name, order_id, and order_date for all customers, ordered by order_date in ascending order.

SELECT 
    C.first_name,
    O.order_id,
    O.order_date

FROM customers as C
INNER JOIN orders AS O
ON C.id = O.customer_id
ORDER BY order_date ASC;

/* Display each customer's first_name along with their total number of orders 
(Hint: use COUNT(o.order_id) instead of COUNT(*) so customers without orders show 0).*/

SELECT 
    C.first_name,
    count(O.order_id)
 
FROM customers as C
INNER JOIN orders AS O
ON C.id = O.customer_id
group by C.first_name
order by count(O.order_id);

--Group by c.id and c.first_name to find all customers whose total sales (SUM(o.sales)) are either less than 20 OR NULL (no orders placed)

SELECT 
    C.id,
    C.first_name,
    SUM(O.sales) as total_sales
    
FROM customers as C
INNER JOIN orders AS O
ON C.id = O.customer_id

group by C.id, C.first_name
having SUM(O.sales) < 20

--ADVANCED JOINS

--LEFT ANTI JOIN (THERE IS NO LEFT ANTI JOIN BUT WE CAN NULL THE ID OF RIGHT COLUMN 

--GET ALL CUSTOMERS WHO HAVEN'T PLACE ANY ORDER

SELECT 
    C.first_name,
    O.order_id

FROM customers AS C
LEFT JOIN orders as O
On C.id = O.customer_id
WHERE O.customer_id is null

--RIGHT ANTI JOIN (THERE IS NO RIGHT ANTI JOIN BUT WE CAN NULL THE ORDER_ID OF LEFT COLUMN 

--get all orders without matching customers

SELECT *
    
FROM customers AS C
RIGHT JOIN orders AS O
ON C.id = O.customer_id
WHERE C.id IS NULL

--get all orders without matching customers USING LEFT JOIN

SELECT *
    
FROM orders AS O
LEFT JOIN customers AS C
ON C.id = O.customer_id
WHERE C.id IS NULL

--FULL JOIN 

--FIND CUSTOMERS WITHOUT ORDER AND ORDERS WITHOUT CUSTOMERS

SELECT *
    
FROM orders AS O
FULL JOIN customers AS C
ON C.id = O.customer_id
WHERE C.id IS NULL OR O.order_id IS NULL

--GET ALL CUSTOMERS ALONG WITH THEIR ORDERS,BUT ONLY FOR CUSTOMERS WHO HAVE PLACED AN ORDERS

SELECT *

FROM customers as C
left join orders as O
on C.id = O.customer_id
where O.customer_id is not null

USE SalesDB
GO

--MULTIPLE JOIN

/* TASK: USING SALESDB, RETRIEVE A LIST OF ALL ORDERS, ALONG WITH THE RELATED CUSTOMER,PRODUCT,AND EMPLOYEE DETAILS.FOR EACH DETAILS
ORDERID,CUSTOMER'S NAME,PRODUCT NAME,SALES,PRICE, SALES PERSON'S NAME */

SELECT 
	O.Quantity,
	O.Sales,
	C.FirstName as Cust_first_name,
	C.LastName as Cust_last_name,
	E.FirstName as Sales_Empl_first_name,
	E.LastName as Sales_Empl_last_name,
	P.Product as Product_name,
	P.Price as Product_price

FROM Sales.Orders as O
left join Sales.customers as C
ON O.CustomerID = C.CustomerID
left join Sales.Employees as E
ON E.EmployeeID = C.CustomerID
left join Sales.Products as P
ON P.ProductID = O.ProductID





select * from Sales.Customers

select * from Sales.Employees

select * from Sales.Orders

select * from Sales.OrdersArchive

select * from Sales.Products


--Practice question for joins in multiple table

/* Write a FULL JOIN between Sales.Products (p) and Sales.Orders (o) on ProductID. Display p.ProductID, p.Product, p.Category, o.OrderID,
and o.Quantity so you can spot which product has zero orders. */

SELECT *

FROM Sales.Products;

SELECT *

FROM Sales.Orders;

SELECT 
    SP.ProductID,
    SP.Product,
    SP.Category,
    SO.OrderID,
    SO.Quantity

FROM Sales.Products as SP
FULL join Sales.Orders as SO
ON SP.ProductID = SO.ProductID;

/*Using FULL JOIN between Sales.Products (p) and Sales.Orders (o), retrieve only the products that 
do not appear in any order (or orders with invalid products).*/

SELECT * FROM Sales.Products
SELECT * FROM Sales.Orders


SELECT 
    SP.ProductID,
    SP.Product,
    SP.Category,
    SO.OrderID,
    SO.Quantity

FROM Sales.Products as SP
full join Sales.Orders as SO
ON SP.ProductID = SO.ProductID
WHERE SO.ProductID is null or SP.ProductID is null

/* Compare Sales.Orders (o) and Sales.OrdersArchive (oa) using a FULL JOIN on OrderID. Display o.OrderID,
o.OrderStatus (as ActiveStatus), oa.OrderID (as ArchiveOrderID), and oa.OrderStatus (as ArchiveStatus) 
to see which active order is missing from the archive. */

SELECT *
FROM Sales.Orders;
SELECT *
FROM Sales.OrdersArchive;

SELECT 
    SO.OrderID,
    SO.OrderStatus,
    OSA.OrderID,
    OSA.OrderStatus

FROM Sales.Orders AS SO
FULL JOIN Sales.OrdersArchive AS OSA
ON SO.OrderID = OSA.OrderID

--Set Operators to combine the row data of different table instead of combining the key column

--conbine the data from employee and customers into one table

-- types of set operator

-- union operators without duplicate

select * from Sales.Customers;

select * from Sales.Employees

select * from Sales.Orders

select * from Sales.OrdersArchive

select * from Sales.Products

Select 
    FirstName,
    LastName

from Sales.Customers

union

Select 
    FirstName,
    LastName

from Sales.Employees

--union all set operators will generator all data with duplicate value as well

--combine the data from employee and customers into one table including duplicates 

Select 
    FirstName,
    LastName

from Sales.Customers

union all

Select 
    FirstName,
    LastName

from Sales.Employees

--except(minus) all set operators return unique rows in 1st table that are not in 2nd table 

--find the employee who are not customers at the same time

Select 
    FirstName,
    LastName

from Sales.Customers

except 
Select 
    FirstName,
    LastName

from Sales.Employees

--intersect operator (data exist in both table)


Select 
    FirstName,
    LastName

from Sales.Customers

intersect 
Select 
    FirstName,
    LastName

from Sales.Employees

-- combine all orders data into one table without duplicates.

select * from Sales.Orders
except 
select * from Sales.OrdersArchive

-- sql function 
-- single row function
-- 1st type manipulation function of single row function 

-- concat function 

Select 
    first_name,
    country,
    CONCAT (first_name, ' ' , country) as Name_country


from customers;

-- lower and upper function 
-- convert the first name into lower case and upper case

Select 
    first_name,
    country,
    CONCAT (first_name, ' ' , country) as Name_country,
    lower (first_name) as low_name,
    Upper (first_name) as Upper_name


from customers;

-- trim function 
--find customers whose first name contains leading or trailing spaces 

Select 
    first_name

from customers
where first_name !=TRIM (first_name)

-- replace function 

select 
'123-456-7890' as old, 
replace('123-456-7890','-','') as new 

select 
'report.txt' as old_name,
REPLACE ('report.txt','.txt','.csv') as new_value 

--calculation function 
--LEN Function to find length of string of digit value

-- calculate the length of each customer's first name

select 
    first_name,
    LEN(trim(first_name)) as len_firstname
from customers

--string function 
-- left and right string function 

--retrieve the first two characters of each first name.

select 
    first_name,
    LEFT (first_name,2) as first_2_char,
        LEFT(trim(first_name),2) as first_2_char

from customers 


--retrieve the first two characters of each last name.

select 
    first_name,
    right (first_name,2) as last_2_char
        --right(trim(first_name),2) as first_2_char

from customers 

--retrieve a list of customers first name after removing the first characters.

select 
    first_name,
    SUBSTRING(TRIM(first_name),2,LEN(first_name)) as sub_name

from customers

-- number function of row level function

select 
    3.517,
    ROUND (3.517,2) as round_2,
    ROUND (3.517,1) as round_1,
    ROUND (3.517,0) as round_0

-- ABS Function to convert the data mismatch to correct format 

select 
    -10,
    ABS(-10),
    ABS(10)

--Date and Time Function of row level function
--Part Extraction 

--date and time function

select 
    OrderDate,
    CreationTime,
    YEAR(CreationTime) Year,
    Month(CreationTime) Month,
    Day(CreationTime) Day
from Sales.Orders


--datepart function (Part Extraction) to extract the data in the form of week wise or quarter wise.
-- syntax - DATEPART(part,date)

select 
    OrderDate,
    CreationTime,
    DATEPART(YEAR,CreationTime) year_dp,
    DATEPART(MONTH,CreationTime) month_dp,
    DATEPART(DAY,CreationTime) day_dp,
    DATEPART(QUARTER,CreationTime) Quarter_dp,
    DATEPART(WEEK,CreationTime) week_dp,
    DATEPART(HOUR,CreationTime) hour_dp,
    DATEPART(MINUTE,CreationTime) minute_dp,
    DATEPART(SECOND,CreationTime) second_dp,
    YEAR(CreationTime) Year,
    Month(CreationTime) Month,
    Day(CreationTime) Day

from Sales.Orders

--datename function (Part Extraction) to extract the data but in string value
-- syntax - DATENAME(part,date)


select 
    OrderDate,
    CreationTime,
    DATENAME(YEAR,CreationTime) year_dn,
    DATENAME(MONTH,CreationTime) month_dn,
    DATENAME(DAY,CreationTime) day_dn,
    DATEPART(YEAR,CreationTime) year_dp,
    DATEPART(MONTH,CreationTime) month_dp,
    DATEPART(DAY,CreationTime) day_dp,
    DATEPART(QUARTER,CreationTime) Quarter_dp,
    DATEPART(WEEK,CreationTime) week_dp,
    DATEPART(HOUR,CreationTime) hour_dp,
    DATEPART(MINUTE,CreationTime) minute_dp,
    DATEPART(SECOND,CreationTime) second_dp,
    YEAR(CreationTime) Year,
    Month(CreationTime) Month,
    Day(CreationTime) Day

from Sales.Orders

-- Datetrunc to reset or minimise the information of perticular date or time

select 
    OrderDate,
    CreationTime,
    DATETRUNC(MINUTE,CreationTime) minute_dt,
    DATETRUNC(MONTH,CreationTime) month_dt,
    DATENAME(YEAR,CreationTime) year_dn,
    DATENAME(MONTH,CreationTime) month_dn,
    DATENAME(DAY,CreationTime) day_dn,
    DATEPART(YEAR,CreationTime) year_dp,
    DATEPART(MONTH,CreationTime) month_dp,
    DATEPART(DAY,CreationTime) day_dp,
    DATEPART(QUARTER,CreationTime) Quarter_dp,
    DATEPART(WEEK,CreationTime) week_dp,
    DATEPART(HOUR,CreationTime) hour_dp,
    DATEPART(MINUTE,CreationTime) minute_dp,
    DATEPART(SECOND,CreationTime) second_dp,
    YEAR(CreationTime) Year,
    Month(CreationTime) Month,
    Day(CreationTime) Day

from Sales.Orders

-- EOMONTH to Get the last date by chnage the date from anything to last date of month

select
    OrderID,
    CreationTime,
    EOMONTH(CreationTime) EndofMonth,
    DATETRUNC(MONTH,CreationTime) startofmonth
    
from Sales.Orders

--how many orders were placed each years

select 
    COUNT(OrderDate),
    Sales
    

from Sales.Orders
group by count(OrderDate)