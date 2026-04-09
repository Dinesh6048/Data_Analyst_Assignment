USE clinic_db;

-- Q1
-- Revenue per sales channel

SELECT 

sales_channel,

SUM(amount) AS revenue

FROM clinic_sales

WHERE YEAR(datetime)=2021

GROUP BY sales_channel;



-- Q2
-- Top 10 valuable customers

SELECT 

uid,

SUM(amount) AS total_spent

FROM clinic_sales

WHERE YEAR(datetime)=2021

GROUP BY uid

ORDER BY total_spent DESC

LIMIT 10;



-- Q3
-- Monthly profit

WITH revenue AS (

SELECT 

MONTH(datetime) AS month,

SUM(amount) AS total_revenue

FROM clinic_sales

GROUP BY MONTH(datetime)

),

expense AS (

SELECT 

MONTH(datetime) AS month,

SUM(amount) AS total_expense

FROM expenses

GROUP BY MONTH(datetime)

)

SELECT 

r.month,

r.total_revenue,

e.total_expense,

(r.total_revenue - e.total_expense)
AS profit

FROM revenue r

JOIN expense e

ON r.month=e.month;



-- Q4
-- Most profitable clinic per city

SELECT *

FROM (

SELECT 

c.city,

cs.cid,

SUM(cs.amount) AS revenue,

RANK() OVER(

PARTITION BY c.city
ORDER BY SUM(cs.amount) DESC

) AS rnk

FROM clinic_sales cs

JOIN clinics c
ON cs.cid=c.cid

GROUP BY 
c.city,
cs.cid

) t

WHERE rnk=1;



-- Q5
-- Second least profitable clinic per state

SELECT *

FROM (

SELECT 

c.state,

cs.cid,

SUM(cs.amount) AS revenue,

DENSE_RANK() OVER(

PARTITION BY c.state
ORDER BY SUM(cs.amount)

) AS rnk

FROM clinic_sales cs

JOIN clinics c
ON cs.cid=c.cid

GROUP BY 
c.state,
cs.cid

) t

WHERE rnk=2;