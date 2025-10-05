create database sale_analysis_2

drop table if exist retail_Sale;

create table retail_sale
(
transactions_id int primary key 
,sale_date date
,sale_time time
,customer_id int 
,gender varchar(50)
,age int
,category varchar(15)
,quantiy int 
,price_per_unit float 
,cogs float  
,total_salex float 
 );
 

 select * from retail_sale limit 50;

 select count(*) from retail_sale ; 

 select * from retail_sale where transactions_id is null ;

 select * from retail_sale where sale_date is null;
-- data cleaning
 select * from retail_sale where sale_time is null
 or sale_Date is null or customer_id is null or gender is null or category is null or quantiy is null or price_per_unit is null
 or cogs is null or total_salex is null ;

-- data cleaning
 delete from retail_sale
 where
 sale_time is null
 or sale_Date is null 
 or customer_id is null 
 or gender is null 
 or category is null 
 or quantiy is null 
 or price_per_unit is null
 or cogs is null 
 or total_salex is null ;


 -- data explore
select count(*) as total_sale from retail_sale;

select count(distinct customer_id) as total_cust from retail_sale;

 select count(distinct category) as total_cust from retail_sale;

 select distinct category as total_category from retail_sale;

select * from retail_sale limit 50;
 -- data analysis and business problem 

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05

select * from retail_sale where sale_date =  '2022-11-05'
-- count 
select count(*) as mon_sale from retail_sale where sale_date ='2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
select * from retail_sale where category = 'Clothing'  and to_char(sale_date , 'yyyy-mm') = '2022-11' and quantiy >= 4  ;


-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

select category , sum(total_salex) as net_sale , count(*) as total_order from retail_sale group by 1

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

select round(avg(age) , 2)  as avg_age from retail_sale where  category = 'Beauty';	

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.

select  * from retail_sale where transactions_id > 1000;


-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select category , gender ,count(*) as total_transaction from retail_sale group by category,gender order by 1


-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
select year,month avg_sale from (
select extract (year from sale_date) as year 
,extract (month from sale_date) as month 
, avg(total_salex) as avg_sale,
rank() over(partition by extract(year from sale_date ) order by avg(total_Salex) desc) as rank
from retail_Sale
group by 1,2
) 
where rank = 1;
 
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 

select  customer_id, max(total_salex) as highes_sale from retail_sale group by 1 order by 2 asc; 

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.

select count(customer_id),category from retail_sale group by category;


-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
with hour_sale as( 
select *,
case when extract (hour from sale_time) <= 12 then 'morning'
when extract (hour from sale_time) between 12 and 17 then 'afternon'
else 'evening'
end shift
from retail_Sale 
)
select shift , count(*) as total_order  from hour_sale group by 1;


