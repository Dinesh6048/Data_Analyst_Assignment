USE hotel_db;

-- Q1
-- For every user get last booked room

SELECT 

b.user_id,
b.room_no

FROM bookings b

JOIN (

SELECT 
user_id,
MAX(booking_date) AS last_date

FROM bookings

GROUP BY user_id

) t

ON b.user_id = t.user_id
AND b.booking_date = t.last_date;


-- Q2
-- Booking billing in November 2021

SELECT 

bc.booking_id,

SUM(
bc.item_quantity * i.item_rate
) AS total_bill

FROM booking_commercials bc

JOIN items i
ON bc.item_id=i.item_id

WHERE 
MONTH(bc.bill_date)=11
AND YEAR(bc.bill_date)=2021

GROUP BY bc.booking_id;



-- Q3
-- October bills > 1000

SELECT 
bc.bill_id,
SUM(
bc.item_quantity * i.item_rate
) AS total_bill

FROM booking_commercials bc

JOIN items i
ON bc.item_id=i.item_id

WHERE 
MONTH(bc.bill_date)=10
AND YEAR(bc.bill_date)=2021

GROUP BY bc.bill_id

HAVING total_bill > 1000;



-- Q4
-- Most & least ordered item each month

WITH item_qty AS (

SELECT 

MONTH(bill_date) AS month,

item_id,

SUM(item_quantity) AS total_qty

FROM booking_commercials

GROUP BY 
MONTH(bill_date),
item_id

),

ranked AS (

SELECT *,

RANK() OVER(
PARTITION BY month
ORDER BY total_qty DESC
) AS most_rank,

RANK() OVER(
PARTITION BY month
ORDER BY total_qty ASC
) AS least_rank

FROM item_qty

)

SELECT *

FROM ranked

WHERE 
most_rank=1
OR least_rank=1;



-- Q5
-- Second highest bill per month

WITH monthly_bill AS (

SELECT 

MONTH(bc.bill_date) AS month,

bc.bill_id,

SUM(
bc.item_quantity * i.item_rate
) AS total_bill

FROM booking_commercials bc

JOIN items i
ON bc.item_id=i.item_id

GROUP BY 
MONTH(bc.bill_date),
bc.bill_id

),

ranked AS (

SELECT *,

DENSE_RANK() OVER(

PARTITION BY month
ORDER BY total_bill DESC

) AS rnk

FROM monthly_bill

)

SELECT *

FROM ranked

WHERE rnk=2;

