--CREATE TABLE
CREATE TABLE RETAIL_SALES(
transactions_id	NUMBER PRIMARY KEY,
sale_date	DATE,
sale_time	TIMESTAMP,
customer_id	NUMBER,
gender	VARCHAR2(15 CHAR),
age	NUMBER,
category VARCHAR2(20 CHAR),
quantiy	NUMBER,
price_per_unit FLOAT,
cogs FLOAT,
total_sale FLOAT
);


SELECT * FROM RETAIL_SALES;

--(DATA CLEANING)
-- CHECK NUL VALUES PRESENT OR NOT 
SELECT * FROM RETAIL_SALES WHERE 
TRANSACTIONS_ID IS NULL OR
SALE_DATE IS NULL OR
SALE_TIME IS NULL OR
CUSTOMER_ID IS NULL OR
GENDER IS NULL OR
AGE IS NULL OR
CATEGORY IS NULL OR
QUANTITY IS NULL OR
PRICE_PER_UNIT IS NULL OR
COGS IS NULL OR
TOTAL_SALE IS NULL ;

DELETE FROM RETAIL_SALES WHERE 
TRANSACTIONS_ID IS NULL OR
SALE_DATE IS NULL OR
SALE_TIME IS NULL OR
CUSTOMER_ID IS NULL OR
GENDER IS NULL OR
AGE IS NULL OR
CATEGORY IS NULL OR
QUANTITY IS NULL OR
PRICE_PER_UNIT IS NULL OR
COGS IS NULL OR
TOTAL_SALE IS NULL ;

COMMIT;

--DATA EXPLORATION

--HOW MANY SALES DO WE HAVE
SELECT COUNT(*) AS TOTAL_SALES FROM RETAIL_SALES;

--HOW MANY UNIQUE CUSTOMERS WE HAVE
SELECT COUNT(DISTINCT CUSTOMER_ID) AS NUMBER_OF_CUSTOMERS FROM RETAIL_SALES;

--HOW MANY CATEGORIES WE HAVE
SELECT COUNT(DISTINCT CATEGORY) AS NUMBER_OF_CATEGORY FROM RETAIL_SALES;
SELECT DISTINCT CATEGORY AS TYPES_OF_CATEGORY FROM RETAIL_SALES;


--DATA ANALYSIS

--1. **Write a SQL query to retrieve all columns for sales made on '2022-11-05**:
SELECT * FROM RETAIL_SALES WHERE TRUNC(SALE_DATE)='05-NOV-22';

SELECT * FROM RETAIL_SALES WHERE retail_sales.sale_date=TO_DATE('05-NOV-22','DD-MON-YY');

--2. **Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022**:
SELECT * FROM RETAIL_SALES WHERE retail_sales.category='Clothing' AND to_char(sale_date,'YYYY-MM')='2022-11' AND  retail_sales.quantity >= 4 ;

--3. **Write a SQL query to calculate the total sales (total_sale) for each category.**:
SELECT CATEGORY,SUM(TOTAL_SALE) AS TOTAL_SALES FROM RETAIL_SALES
GROUP BY CATEGORY;

--4. **Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.**:
SELECT ROUND(AVG(AGE)) AS AVERAGE_AGE FROM RETAIL_SALES WHERE retail_sales.category='Beauty';

--5. **Write a SQL query to find all transactions where the total_sale is greater than 1000.**:
SELECT * FROM RETAIL_SALES WHERE retail_sales.total_sale>1000;

--6. **Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.**:
SELECT GENDER,CATEGORY,COUNT(*) AS NO_OF_TRANSACTIONS FROM RETAIL_SALES GROUP BY GENDER,CATEGORY;

--7. **Write a SQL query to calculate the average sale for each month. Find out best selling month in each year**:
WITH CTE AS (
    SELECT
        EXTRACT(YEAR FROM sale_date)  AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        round(avg(total_sale),2)      AS total_sales
    FROM
        retail_sales
    GROUP BY
        EXTRACT(MONTH FROM sale_date),
        EXTRACT(YEAR FROM sale_date)
),
 CTE_2 AS (
SELECT
  YEAR,MONTH,TOTAL_SALES,RANK() OVER ( PARTITION BY YEAR ORDER BY total_sales DESC) AS RN
FROM  CTE)

SELECT YEAR,MONTH,TOTAL_SALES FROM CTE_2 WHERE RN=1  ;


--8. **Write a SQL query to find the top 5 customers based on the highest total sales **:

SELECT * FROM (
SELECT CUSTOMER_ID,SUM(TOTAL_SALE) AS TOTAL_SALES FROM RETAIL_SALES GROUP BY CUSTOMER_ID ORDER BY 2 DESC 
)
FETCH FIRST 5 ROWS ONLY;

--9. **Write a SQL query to find the number of unique customers who purchased items from each category.**:
SELECT 
CATEGORY,
COUNT(DISTINCT CUSTOMER_ID) AS UNIQUE_CUSTOMERS
FROM RETAIL_SALES 
group by category;

--10. **Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)**:
with CTE AS (
SELECT a.*,
CASE WHEN TO_CHAR(TO_DATE(SALE_TIME,'HH24:MI:SS'),'HH')<12 THEN 'MORNING' 
WHEN TO_CHAR(TO_DATE(SALE_TIME,'HH24:MI:SS'),'HH') BETWEEN 12 AND 17 THEN 'AFTERNOON'
ELSE 'EVENING'
END AS SHIFT
FROM RETAIL_SALES a
)

SELECT SHIFT,COUNT(TRANSACTIONS_ID) FROM CTE GROUP BY SHIFT;

---END OF PROJECT --------