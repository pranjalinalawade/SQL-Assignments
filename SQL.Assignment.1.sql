-- Create two Databases Name :- Brands , and  Products 
CREATE DATABASE BRANDS;
CREATE DATABASE PRODUCTS;

--Using Databases
USE brands;
USE PRODUCTS;

--Create two tables in SQL Server  name  as ITEMS_TABLE AND PRODUCT_SALES_TABLE

CREATE TABLE ITEMS_TABLE(
   ITEM_ID INT PRIMARY KEY,
   ITEM_DESCRIPTION VARCHAR(100),
   VENDOR_NOS INT,
   VENDOR_NAME VARCHAR(100),
   BOTTLE_SIZE INT,
   BOTTLE_PRICE DECIMAL(10,2)
);

CREATE TABLE PRODUCT_SALES_TABLE (
    Product_Id INT,
    Country VARCHAR(50),
    Product VARCHAR(50),
    Units_Sold DECIMAL(10,1),
    Manufacturing_Price INT,
    Sale_Price INT,
    Gross_Sales INT,
    Sales INT,
    COGS INT,
    Profit INT,
    Date DATE,
    Month_Number INT,
    Month_Name VARCHAR(20),
    Year INT
);


--INSERTING TABLE DATA
INSERT INTO ITEMS_TABLE
(Item_Id, item_description, vendor_nos, vendor_name, bottle_size, bottle_price)
VALUES
(1, 'Travis Hasse Apple Pie', 305, 'Mhw Ltd', 750, 9.77),
(2, 'D''aristi Xtabentun', 391, 'Anchor Distilling (preiss Imports)', 750, 14.12),
(3, 'Hiram Walker Peach Brandy', 370, 'Pernod Ricard Usa/austin Nichols', 1000, 6.50),
(4, 'Oak Cross Whisky', 305, 'Mhw Ltd', 750, 25.33),
(5, 'Uv Red(cherry) Vodka', 380, 'Phillips Beverage Company', 200, 1.97),
(6, 'Heaven Hill Old Style White Label', 259, 'Heaven Hill Distilleries Inc.', 750, 6.37),
(7, 'Hyde Herbal Liqueur', 194, 'Fire Tail Brands Llc', 750, 5.06),
(8, 'Dupont Calvados Fine Reserve', 403, 'Robert Kacher Selections', 750, 23.61);


INSERT INTO PRODUCT_SALES_TABLE
(Product_Id, Country, Product, Units_Sold, Manufacturing_Price, Sale_Price, Gross_Sales, Sales, COGS, Profit, Date, Month_Number, Month_Name, Year)
VALUES
(1, 'Canada', 'Carretera', 1618.5, 3, 20, 32370, 32370, 16185, 16185, '2014-01-01', 1, 'January', 2014),
(2, 'Germany', 'Carretera', 1321, 3, 20, 26420, 26420, 13210, 13210, '2015-01-01', 1, 'January', 2015),
(3, 'France', 'Carretera', 2178, 3, 15, 32670, 32670, 21780, 10890, '2016-06-01', 6, 'June', 2016),
(4, 'Germany', 'Carretera', 888, 3, 15, 13320, 13320, 8880, 4440, '2017-06-01', 6, 'June', 2017),
(5, 'Mexico', 'Carretera', 2470, 3, 15, 37050, 37050, 24700, 12350, '2018-06-01', 6, 'June', 2018),
(6, 'Germany', 'Carretera', 1513, 3, 350, 529550, 529550, 393380, 136170, '2019-12-01', 12, 'December', 2019),
(7, 'Germany', 'Montana', 921, 5, 15, 13815, 13815, 9210, 4605, '2020-03-01', 3, 'March', 2020),
(8, 'Canada', 'Montana', 2518, 5, 12, 30216, 30216, 7554, 22662, '2021-06-01', 6, 'June', 2021);

-- Delete those product having the Units Sold 1618.5 , 888 and 2470.
DELETE FROM PRODUCT_SALES_TABLE
WHERE Units_Sold IN (1618.5, 888, 2470);

-- Select all records from the ITEMS_TABLE table. 
select* from ITEMS_TABLE;

--Select the item_description and bottle_price for all items in the ITEMS_TABLE table. 
SELECT item_description, bottle_price
FROM ITEMS_TABLE;

--. Find the item_description and bottle_price of items where bottle_price is greater than 20.
SELECT item_description, bottle_price from ITEMS_TABLE
where bottle_price>20;

--Select Unique Country from the product_sales table 

SELECT DISTINCT COUNTRY
FROM PRODUCT_SALES_TABLE;

--Count the number of Countries in the product_sales table
SELECT COUNT(DISTINCT Country) AS CountryCount
FROM PRODUCT_SALES_TABLE;

--How Many Countries are there which contain the sales price between 10 to 20 
SELECT COUNTRY,Sale_Price
FROM PRODUCT_SALES_TABLE
WHERE Sale_Price BETWEEN 10 AND 20;

--Find the Total Sale Price  and  Gross Sales 
SELECT 
SUM(SALE_PRICE) AS TOTALSALEPRICE,
SUM(GROSS_SALES) AS TOTALGROSSSALES
FROM PRODUCT_SALES_TABLE;

-- In which year we have got the highest sales 
SELECT* FROM PRODUCT_SALES_TABLE;

SELECT Year, SUM(SALES) AS Totalsales
FROM PRODUCT_SALES_TABLE
GROUP BY YEAR
ORDER BY Totalsales DESC;

--Which Product having the sales of $ 37,050.00
SELECT Product
FROM PRODUCT_SALES_TABLE
WHERE Sales = 37050;

-- Which Countries lies between profit of $ 4605 to $  22662
SELECT COUNTRY,PROFIT
FROM PRODUCT_SALES_TABLE
WHERE PROFIT BETWEEN 4605 AND 22662;

-- Which Product Id having the sales of $ 24 , 700.00 
SELECT Product_Id
FROM PRODUCT_SALES_TABLE
WHERE Sales = 24700;

--Find the total Units Sold for each Country. 
SELECT COUNTRY, (UNITS_SOLD) AS TOTALUNITS
FROM PRODUCT_SALES_TABLE;

SELECT Country, SUM(Units_Sold) AS TotalUnits
FROM PRODUCT_SALES_TABLE
GROUP BY Country ;

--Find the average sales for each country 
SELECT COUNTRY, AVG(sales) AS average_sales
FROM PRODUCT_SALES_TABLE
GROUP BY COUNTRY
ORDER BY AVERAGE_SALES DESC;

--Retrieve all products sold in 2014 
SELECT YEAR
from PRODUCT_SALES_TABLE
where YEAR='2014';

SELECT *
FROM PRODUCT_SALES_TABLE
WHERE Year = 2014;

--Find the maximum Profit in the product_sales table. 

SELECT *
FROM PRODUCT_SALES_TABLE
WHERE Profit = (SELECT MAX(Profit) FROM PRODUCT_SALES_TABLE);

--Retrieve the records from product_sales where Profit is greater than the average Profit of all records.
SELECT *
FROM PRODUCT_SALES_TABLE
WHERE PROFIT > (SELECT AVG(PROFIT) FROM PRODUCT_SALES_TABLE);

--Find the item_description having the bottle size of 750

SELECT* FROM ITEMS_TABLE;

SELECT ITEM_DESCRIPTION
FROM ITEMS_TABLE
WHERE BOTTLE_SIZE=750;

--Find the vendor Name having the vendor_nos 305 , 380 ,391 

SELECT  vendor_name ,VENDOR_NOS
FROM ITEMS_TABLE
WHERE vendor_nos IN (305, 380, 391);

--What is total Bottle_price 
SELECT SUM(BOTTLE_PRICE) AS TOTALBOTTLEPRICE
FROM ITEMS_TABLE;

--Make Primary Key to Item_id

--Which item id having the bottle_price of $ 5.06

SELECT ITEM_ID
FROM ITEMS_TABLE
WHERE BOTTLE_PRICE=5.06;

--Apply INNER  , FULL OUTER , LEFT JOIN types on both the table 
--inner join
SELECT *
FROM PRODUCTS.dbo.PRODUCT_SALES_TABLE a
 inner JOIN BRANDS.dbo.ITEMS_TABLE b
    ON a.Product_Id = b.Item_Id;

--full outer join
SELECT *
FROM PRODUCTS.dbo.PRODUCT_SALES_TABLE a
 right JOIN BRANDS.dbo.ITEMS_TABLE b
    ON a.Product_Id = b.Item_Id;

-- left join
SELECT *
FROM PRODUCTS.dbo.PRODUCT_SALES_TABLE a
 inner JOIN BRANDS.dbo.ITEMS_TABLE b
    ON a.Product_Id = b.Item_Id;

--Find the item_description and Product having the gross sales of 13,320.00 

SELECT i.item_description, p.Product,Gross_Sales
FROM BRANDS.dbo.ITEMS_TABLE i
JOIN PRODUCTS.dbo.PRODUCT_SALES_TABLE p
ON i.ITEM_ID = p.Product_Id
WHERE p.Gross_sales = 13,320.00;

--Split the Item_description Column into Columns Item_desc1 and Item_desc2 
SELECT 
    SUBSTRING(Item_description, 1, CHARINDEX(' ', Item_description) - 1) AS Item_desc1,
    SUBSTRING(Item_description, CHARINDEX(' ', Item_description) + 1, LEN(Item_description)) AS Item_desc2
FROM ITEMS_TABLE;

--Find the top 3 most expensive items in the ITEMS_TABLE table.

select top 3*
from ITEMS_TABLE
order by BOTTLE_PRICE desc;

--find the total Gross Sales and Profit for each Product in each Country. 
select country,PRODUCT,
sum(gross_sales) as totalgrosssales,
sum(profit)as totalprofit
from PRODUCT_SALES_TABLE
group by country,Product;

--Find the vendor_name and item_description of items with a bottle_size of 750 and bottle_price less than 10.
select vendor_name,item_description,BOTTLE_PRICE,BOTTLE_SIZE
from ITEMS_TABLE
where bottle_size=750 and bottle_price<10;

--Find the Product with the highest Profit in 2019.
select TOP 1 PRODUCT,PROFIT
from PRODUCT_SALES_TABLE
where YEAR=2019
ORDER BY Profit DESC;

--Retrieve the Product_Id and Country of all records where the Profit is at least twice the COGS. 

SELECT PRODUCT_ID,COUNTRY
FROM PRODUCT_SALES_TABLE
WHERE PROFIT>=2*COGS;

--Find the Country that had the highest total Gross Sales in 2018 
SELECT TOP 1
    Country,
    SUM(Gross_sales) AS TotalGrossSales
FROM PRODUCT_SALES_TABLE
WHERE YEAR = 2018
GROUP BY Country
ORDER BY TotalGrossSales DESC;

SELECT* FROM PRODUCT_SALES_TABLE;

--Calculate the total Sales for each Month Name across all years. 

SELECT Month_Name,
  SUM(SALES) AS TOTALSALES
FROM PRODUCT_SALES_TABLE
GROUP BY Month_Name
ORDER BY TOTALSALES DESC;

/*List the item_description and vendor_name for items 
whose vendor_nos exists more than once in the ITEMS_TABLE 
table. 
*/
SELECT vendor_nos, item_description, vendor_name
FROM ITEMS_TABLE
WHERE vendor_nos IN (
    SELECT vendor_nos
    FROM ITEMS_TABLE
    GROUP BY vendor_nos
    HAVING COUNT(*) > 1
);

/*Find the average Manufacturing Price for Product in each 
Country and only include those Country and Product 
combinations where the average is above 3*/

SELECT
    Product,
    Country,
    AVG(Manufacturing_Price) AS AvgManufacturingPrice
FROM PRODUCT_SALES_TABLE
GROUP BY Product, Country
HAVING AVG(Manufacturing_Price) > 3;

 --Find the item_description and bottle_price of items that have the same vendor_name as items with Item_Id 1. 
use BRANDS;
SELECT item_description, bottle_price
FROM items_table
WHERE vendor_name = (
    SELECT vendor_name 
    FROM items_table 
    WHERE item_id = 1
);

--stored procedure to get items with bottle_price > given value
CREATE PROCEDURE GetItemOverPrice 
    @MIN_PRICE DECIMAL(10,2)
AS
BEGIN
    SELECT * 
    FROM items_table 
    WHERE bottle_price > @MIN_PRICE;
END;
GO

EXEC GetItemOverPrice @MIN_PRICE = 20.00;

--Find item_description containing "Whisky" (case-insensitive)
SELECT item_description
FROM items_table
WHERE item_description LIKE '%Whisky%';

--Find Country and Product with profit greater than average

use PRODUCTS;
SELECT country, product, profit
FROM product_sales_table
WHERE profit > (
    SELECT AVG(profit) FROM product_sales_table
);

--Combine item_description and vendor_name
use BRANDS;
SELECT 
    CONCAT(item_description, ' - ', vendor_name) AS combined_info
FROM 
    items_table;

--Bottle price rounded to 1 decimal place
SELECT 
    item_id,
    item_description,
    bottle_price,
    ROUND(bottle_price, 1) AS rounded_bottle_price
FROM 
    items_table;

--Number of days between today and sale date
use PRODUCTS;
SELECT 
    product_id,
    product,
    date,
    DATEDIFF(DAY, date, GETDATE()) AS days_difference
FROM 
    product_sales_table;
