

-- DATA CLEANING OF EACH TABLE --

describe events

SELECT
created_at,
          DATE( created_at) AS created_date,
          TIME( created_at) AS created_time
          FROM events;

ALTER TABLE events
ADD COLUMN created_date DATE,
ADD COLUMN created_time TIME;

UPDATE events
   SET
   created_date = DATE(created_at),
   created_time = TIME(created_at);
   
select * from events
   
Alter table events
drop column created_at
   
select * from distribution_centers
describe distribution_centers
   
SELECT * FROM INVENTORY_ITEMS
DESCRIBE INVENTORY_ITEMS
   

SELECT CREATED_AT,
	   DATE(CREATED_AT) AS CREATED_DATE,
	   TIME(CREATED_AT) AS CREATED_TIME
	   FROM INVENTORY_ITEMS
          
ALTER TABLE INVENTORY_ITEMS
ADD COLUMN CREATED_DATE DATE,
ADD COLUMN CREATED_TIME TIME

UPDATE  INVENTORY_ITEMS
SET
   created_date = DATE(created_at),
   created_time = TIME(created_at)

ALTER TABLE  INVENTORY_ITEMS
DROP COLUMN CREATED_AT

select * from orders
describe orders

ALTER TABLE ORDERS
ADD COLUMN CREATED_TIME TIME,
ADD COLUMN CREATED_DATE DATE

UPDATE ORDERS
SET 
    CREATED_TIME = TIME(CREATED_AT),
    CREATED_DATE = DATE(CREATED_AT)
    
ALTER TABLE ORDERS
DROP COLUMN CREATED_AT 

select * from order_items
describe order_items

ALTER TABLE ORDER_ITEMS
ADD COLUMN CREATED_TIME TIME,
ADD COLUMN CREATED_DATE DATE

UPDATE ORDER_ITEMS
SET 
    CREATED_TIME = TIME(CREATED_AT),
    CREATED_DATE = DATE(CREATED_AT)
    
ALTER TABLE ORDER_ITEMS
DROP COLUMN SHIPPED_TIME

ALTER TABLE ORDER_ITEMS
ADD COLUMN SHIPPED_TIME TIME,
ADD COLUMN SHIPPED_DATE DATE

UPDATE ORDER_ITEMS
SET 
   SHIPPED_TIME = TIME(SHIPPED_AT),
    SHIPPED_DATE = DATE(SHIPPED_AT)
    
ALTER TABLE ORDER_ITEMS
ADD COLUMN DELIVERE_TIME TIME,
ADD COLUMN DELIVERED_DATE DATE  

UPDATE ORDER_ITEMS
SET 
   DELIVERE_TIME = TIME(DELIVERED_AT),
   DELIVERED_DATE = DATE(DELIVERED_AT)
   
ALTER TABLE ORDER_ITEMS
ADD COLUMN RETURNED_TIME TIME,
ADD COLUMN RETURNED_DATE DATE  

UPDATE ORDER_ITEMS
SET 
    RETURNED_TIME = TIME(RETURNED_AT),
    RETURNED_DATE = DATE(RETURNED_AT);
    
ALTER TABLE order_items
DROP COLUMN delivered_at
    
ALTER TABLE order_items
DROP COLUMN RETURNED_at
    
    
ALTER TABLE ORDERS
ADD COLUMN SHIPPED_TIME TIME,
ADD COLUMN SHIPPED_DATE DATE
    
UPDATE ORDERS
SET 
   SHIPPED_TIME = TIME(SHIPPED_AT),
   SHIPPED_DATE = DATE(SHIPPED_AT)
    
ALTER TABLE ORDERS
ADD COLUMN RETURNED_TIME TIME,
ADD COLUMN RETURNED_DATE DATE
    
    
UPDATE ORDERS
SET 
   RETURNED_TIME = TIME(RETURNED_AT),
   RETURNED_DATE = DATE(RETURNED_AT)
    
ALTER TABLE ORDERS
DROP COLUMN RETURNED_AT

ALTER TABLE ORDERS
DROP COLUMN SHIPPED_AT

ALTER TABLE ORDERS
DROP COLUMN DELIVERED_AT


-- 50 REAL WORLD SQL PROBLEMS 

-- 1. List all users from the users table.
SELECT * FROM  USERS

-- 2. Select the first name and email of all users.
 SELECT FIRST_NAME,EMAIL FROM USERS
 
-- 3. Find all products with a retail price greater than 100.
SELECT ID,NAME,BRAND,RETAIL_PRICE FROM PRODUCTS WHERE RETAIL_PRICE >=200

-- 4. Show all orders that have the status ‘COMPLETE’.
SELECT * FROM ORDERS WHERE STATUS = "COMPLETE"

-- 5. Get all events where event_type = 'cancel'.
SELECT ID,USER_ID,SEQUENCE_NUMBER,
       IP_ADDRESS,CITY,STATE,EVENT_TYPE 
       FROM EVENTS WHERE EVENT_TYPE="CANCEL"

-- 6. Display all inventory items belonging to product_category = ''Accessories''.
SELECT *
FROM INVENTORY_ITEMS WHERE  product_category = "Accessories"

-- 7. Show the product name and brand from the products table.
SELECT DISTINCT NAME, BRAND FROM PRODUCTS 

-- 8. List all distribution centers with their latitude and longitude.
SELECT * FROM DISTRIBUTION_CENTERS

-- 9. Select users who live in the state ‘TEXAS’.
SELECT * FROM USERS WHERE STATE = "TEXAS"

-- 10. Show all order_items where status = 'returned'.
SELECT * FROM ORDERS WHERE STATUS = "RETURNED"


--  40 INTERMEDIATE SQL QUESTIONS --



-- 1. List all orders with the corresponding user’s first_name and last_name.
SELECT ID,
       FIRST_NAME,
       LAST_NAME,
       O.GENDER,
       EMAIL,ORDER_ID,
       STATUS,NUM_OF_ITEM
       FROM USERS U JOIN ORDERS O ON U.ID=O.USER_ID
       
-- 2. Show order_items along with the product name from the products table.
SELECT ORDER_ID,
       USER_ID,
       PRODUCT_ID,
       INVENTORY_ITEM_ID,
       STATUS,
       SALE_PRICE,
       NAME,CATEGORY,
       BRAND 
       FROM ORDER_ITEMS OT JOIN PRODUCTS P 
       ON OT.ID=P.ID

-- 3. Retrieve all inventory items along with their distribution center name.
SELECT IT.ID,
	   PRODUCT_ID,COST,PRODUCT_CATEGORY,
       PRODUCT_NAME,PRODUCT_BRAND,
	   PRODUCT_RETAIL_PRICE,
       DC.ID,NAME
	   FROM INVENTORY_ITEMS IT JOIN DISTRIBUTION_CENTERS DC

-- 4. Show all orders and the number of items purchased (from orders).
SELECT ORDER_ID, 
	   NUM_OF_ITEM FROM ORDERS 
       ORDER BY NUM_OF_ITEM DESC

-- 5.List products where the retail_price is at least 30% more than cost
SELECT id,
       name,
       cost,
       retail_price,
       brand,
       category
FROM products
WHERE retail_price >= cost * 1.3;


-- 6. Display all order_items along with the cost and retail_price of the product.
SELECT ORDER_ID,
       NAME,CATEGORY,
       PRODUCT_ID,
       SALE_PRICE,COST,
       RETAIL_PRICE FROM PRODUCTS P JOIN ORDER_ITEMS OT
       ON
       P.ID=OT.ID
    
    
-- 7. List each order and the distribution center where the item was shipped from.
SELECT O.ORDER_ID,
       O.USER_ID,
       O.STATUS,
       DC.NAME AS SHIPPED_FROM 
       FROM ORDERS AS O LEFT JOIN ORDER_ITEMS AS OT 
	   ON 
	   O.USER_ID=OT.USER_ID
	   LEFT JOIN DISTRIBUTION_CENTERS AS DC  
       ON  
       OT.ID=DC.ID
  
      
-- 8. Show all users and the orders they placed. Include users with no orders.
SELECT U.ID,O.ORDER_ID,
	   U.FIRST_NAME,
       U.LAST_NAME,
       U.EMAIL,U.AGE,
       U.GENDER,NUM_OF_ITEM
       FROM USERS AS U LEFT JOIN ORDERS AS O 
       ON
       U.ID=O.USER_ID
       ORDER BY NUM_OF_ITEM
       
       
-- 9. Find products that have never been sold (not present in order_items).
SELECT  DISTINCT NAME,CATEGORY,BRAND FROM PRODUCTS 
WHERE ID NOT IN  (SELECT ID FROM ORDER_ITEMS)


-- 10. Display all events with the associated user’s city and traffic_source.
SELECT SESSION_ID,
       IP_ADDRESS,E.STATE,
       USER_ID 
       FROM EVENTS AS E LEFT JOIN USERS AS U
       ON
       E.ID= U.ID
       


-- 11. Count how many orders are present for each order status.
 SELECT STATUS,
        COUNT(*) AS NO_OF_ORDERS
        FROM ORDERS
        GROUP BY STATUS
        
-- 12. Find the total sale_price for each product_id in order_items.
SELECT PRODUCT_ID,SUM(SALE_PRICE) AS TOTAL_SALES
FROM ORDER_ITEMS
GROUP BY PRODUCT_ID

-- 13. Count the number of users per state.
SELECT STATE,
       COUNT(*) AS NO_OF_USERS FROM USERS
       GROUP BY STATE
       ORDER BY NO_OF_USERS
       
-- 14. Show the top 5 most sold products by order count.
SELECT P.NAME,
       COUNT(O.ORDER_ID) AS ORDERS_COUNT
       FROM PRODUCTS AS P JOIN ORDERS AS O
       ON P.ID = O.ORDER_ID
       GROUP BY P.NAME
       

-- 15. Find average product_retail_price for each product_category.
SELECT CATEGORY,
       AVG(RETAIL_PRICE) AS AVERAGE_PRICE
       FROM PRODUCTS
       GROUP BY CATEGORY
       
       
-- 16. Count how many events occurred for each browser type.
SELECT BROWSER,
COUNT(*) AS NO_OF_EVENTS
FROM EVENTS 
GROUP BY BROWSER

-- 17. Count how many unique users triggered events in each city.
SELECT CITY,
       COUNT(DISTINCT(USER_ID)) AS NO_OF_USERS
       FROM EVENTS 
       GROUP BY CITY
       ORDER BY NO_OF_USERS DESC

-- 18. Find the number of items returned per category.
SELECT P.CATEGORY,
	   COUNT(O.STATUS) NO_OF_RETURNS 
       FROM ORDERS AS O JOIN PRODUCTS AS P
       ON O.USER_ID = P.ID
       WHERE STATUS = "RETURNED"
       GROUP BY P.CATEGORY
       

-- 19. Show top 5 total revenue per day (sum of sale_price).
SELECT delivered_date,
       sum(sale_price) as revenue_per_day
       from order_items
       group by delivered_date
       order by revenue_per_day desc
       limit 5
       

-- 20. Count orders created per month.
select  monthname(created_date) as order_month,
        count(*) as no_of_orders
        from order_items
        group by monthname(created_date)
        order by order_month



-- 21. Find users who placed the highest number of orders.
select u.id, first_name,
	   last_name,
       count(ot.order_id) as no_of_orders
       from users as u join order_items as ot
       on 
       ot.user_id = u.id
       group by user_id,  
                first_name,
                last_name
	   order by no_of_orders desc 
       limit 5


-- 22. Display products whose retail_price is above the average retail_price.
select name as product_name,
       retail_price,
       avg(retail_price) as avg_price
       from products
       group by  product_name,
                  retail_price
	   having
	   avg(retail_price)<=retail_price
                
                
-- 23. Show users who returned at least one order.
select id,
       first_name,
       last_name,email,
       status,
       count(status) no_of_returns 
       from users u join orders o 
       on u.id = o.user_id
       where status = "returned"
       group by id,
                first_name,
                last_name,
                email,status
	  having count(status)>=1


-- 24. List  categories that have more than 100 products.
select category,
	   count(*) as count_of_products
	   from products 
	   group by  category
	   having count(*)>100
	   order by count(*) desc


-- 25. Find the top 3 distribution centers by the number of inventory items.
select dc.name as distribution_center,
       count(it.product_id) as total_items
       from 
       distribution_centers as dc 
       join inventory_items as it
       on
       dc.id =it.product_distribution_center_id
       group by  dc.name
       order by total_items desc 
       limit 3
       

-- 26. Show all orders where the number of items is greater than the average items per order.
SELECT *
FROM orders
WHERE num_of_item > (
        SELECT AVG(num_of_item)
        FROM orders)
      


-- 27. List users who have never triggered any event.
select u.id,
       first_name,
       last_name,email
       from users as u join events as e
       on
       u.id=e.user_id
       where u.id 
       not in 
			( select id from events)
            
            
-- 28. Show orders that were delivered faster than the average delivery time.
select order_id,
       delivere_time 
	   from order_items 
	   where delivere_time >
	  (select avg(delivere_time) from order_items)


-- 29. Find products that cost more than the most expensive item in the 'active' category.
select  category,
		name as product_name,
        retail_price from products 
        where 
        retail_price>(
        select max(retail_price) from products where category ="active")
        
-- 30. Find users older than the average user age.
select id,
       first_name,last_name,
       email,age
       from users
	   where age >
                  (select avg(age) from users)
	 

-- 31. Calculate delivery days for each order using delivered_date - shipped_date.

select ot.order_id,
       datediff(delivered_date,shipped_date) as no_of_days
       from order_items as ot
       join orders o 
       on 
       o.order_id = ot.order_id
       order by no_of_days desc
       
      
-- 32. Show the number of events per hour of the day (from created_time).
select hour(created_time) as hours,
	   count(*) as no_of_events
       from 
       events
       group by 
       hour(created_time)
       order by hours
       
       
-- 33. Find the most popular traffic_source among users.
select traffic_source,
       count(*) as no_of_users
       from users
       group by traffic_source
       order by traffic_source desc
       

-- 34. Show weekly order counts (group by week).
select
case when day (created_date) between 1 and 7 then "week 1"
     when day (created_date) between 8 and 14 then "week 2"
     when day (created_date) between 15 and 21 then "week 3"
     when day (created_date) between 22 and 28 then "week 4"
     else "week 5"
     end as weeks_of_month,
count(*) as no_of_orders
from orders
group by weeks_of_month
order by weeks_of_month


-- 35. Find all orders where delivered_date is earlier than shipped_date (data quality check).
select o.order_id,product_id from order_items ot join orders o 
on ot.order_id=o.order_id
where delivered_date > shipped_date
       
-- 36. Calculate revenue per product using sum(sale_price).
select name as product_name,
	   product_id,
       sum(sale_price) as revenue_per_product
       from products as p join order_items as ot
       on
       p.id=ot.product_id
       group by name,
               product_id
	   order by revenue_per_product desc
      

-- 37. Show repeat customers (users who placed more than 1 order).
select id,
       first_name, 
       last_name,email,
       count(order_id) as no_of_orders
       from users u
       join orders o on u.id=o.user_id
       group by id,
				first_name,
                last_name,email
       having count(order_id) >=2

-- 38. Determine the most active user based on number of events.
select user_id,
       count(*) as no_of_events
       from events 
       group by user_id 
       order by
       no_of_events desc
       limit 1
       
-- 39. Find average return rate = returned_orders / total_orders per month.



-- 40. Show top 10 cities with the highest revenue.
select u.city,
       sum(sale_price) as revenue_per_city
       from order_items as ot join users u 
	   on 
       u.id = ot.user_id
       group by u.city
       order by revenue_per_city desc 
       limit 10
       
       
-- 41.Find the top 3 most sold brands based on total sale_price, using RANK() to handle ties.
SELECT P.BRAND,
       OT.SALE_PRICE,
       RANK() OVER(ORDER BY OT.SALE_PRICE DESC ) AS RANKK 
       FROM PRODUCTS AS P 
	   JOIN ORDER_ITEMS AS OT 
       ON 
       OT.PRODUCT_ID = P.ID
       LIMIT 3
       
       

-- --42. Find distribution centers that stocked more than 500 inventory items.
SELECT 
    dc.id,
    dc.name,
    COUNT(it.id) AS total_items
FROM distribution_centers dc
JOIN inventory_items it
    ON dc.id = it.product_distribution_center_id
GROUP BY dc.id, dc.name
HAVING COUNT(it.id) > 500;


-- 43. Find the total number of users from each state.
select city,count(*) as no_of_users 
       from users 
       group by city
       order by no_of_users desc








