--- sql retail sales analysis---
create database sql_project1;
use sql_project1;
create table retail_salesdb (
         transactions_id int primary key,	
		 sale_date	date,
         sale_time	time,
		 customer_id int,
         gender	varchar(15),
         age int,
         category varchar(50),	
		 quantiy int,
		 price_per_unit float,	
         cogs float,
         total_sale float
);
describe retail_salesdb;
select * from retail_salesdb;
select * from retail_salesdb where transactions_id limit 100;
select count(*) as total from retail_salesdb;
select * from retail_salesdb where transactions_id is null;
select * from retail_salesdb where sale_date is null;
select * from retail_salesdb where age is null
or gender is null or customer_id is null;
---- data exploration
select count(*) from retail_salesdb;
--- how many customer we have
select count(distinct customer_id) from retail_salesdb;
select distinct category from retail_salesdb;
--- data analyst problem
select * from retail_salesdb where sale_date='2022-11-05';
select * from retail_salesdb where 
category='clothing' and year(sale_date)=2022 and month(sale_date)=11 and quantiy>=4 ;
select category,sum(total_sale) as netsales,count(*) as counthave from retail_salesdb
group by category;
select category,round(avg(age),2) as average from retail_salesdb
group by category having category='beauty';
select * from retail_salesdb where total_sale>1000;
select category,gender ,count(*) as total from retail_salesdb
group by category, gender
order by 1;
select * from retail_salesdb;
select * from(
select year(sale_date),month(sale_date),avg(total_sale) as average, 
rank() over (partition by year(sale_date) order by avg(total_sale) desc) as ranking from retail_salesdb
group by year(sale_date),month(sale_date)
order by average desc ) as p1 where ranking=1;
select customer_id,sum(total_sale) as total from retail_salesdb
group by customer_id
order by total desc limit 5; 
select customer_id,sum(total_sale) as total from retail_salesdb
group by customer_id
order by total desc limit 5;
select category,count(distinct(customer_id)) as uniquecustomer
from retail_salesdb group by category;
with hourely as(
select *,
case
when hour(sale_time)<=12 then'morning'
when hour(sale_time) between 12 and 17 then 'afternoon'
else 'evening'
end as timing
from retail_salesdb) 
select timing,count(*) as totalcount from hourely
group by timing;