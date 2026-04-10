select * from store_data;

update store_data 
set item_fat_content =
case when item_fat_content in ('LF','Low Fat') then 'Low fat'
	 when item_fat_content in ('reg','regular') then 'Regular'
	 else item_fat_content
	 end;

select distinct(item_fat_content) from store_data;

-- no of order
select count(*) from store_data;

-- TOTAL SALES
select round(sum(sales)::numeric,2) as total_sale from store_data;

alter table store_data rename rating to cust_rating;

-- AVERAGE SALES
select round(avg(sales)::numeric,2) as avg_sales from store_data
where Outlet_Establishment_Year = 2022;

-- AVERAGE CUST_RATING
select round(avg(cust_rating)::numeric,2) as avg_rat from store_data;


-- total_sales by fat_content
select Item_Fat_Content, round(sum(sales)::numeric,2) as total_sales
from store_data
group by Item_Fat_Content order by total_sales desc;

-- total sales by item type
select Item_Type, round(sum(sales)::numeric,2) as total_sales
from store_data
group by Item_Type order by total_sales desc;

-- Fat Content by Outlet for Total Sales

select Item_Fat_Content,Outlet_Location_Type, sum(sales) as total_sales
from store_data
group  by Item_Fat_Content,Outlet_Location_Type 
order by total_sales desc;

-- Total Sales by Outlet Establishment
select Outlet_Establishment_Year, round(sum(sales)::numeric,2) as total_sales
from store_data
group by Outlet_Establishment_Year
order by total_sales desc;

-- Percentage of Sales by Outlet Size
select Outlet_Size, round(sum(sales)::numeric,2) as total_sales, ROUND(
    (SUM(sales) * 100.0 / SUM(SUM(sales)) OVER ())::numeric,
    2
) as percentage
from store_data
group by outlet_size 
order by percentage desc;

-- Sales by Outlet Location
select Outlet_Location_Type, 
round(sum(sales)::numeric,2) as total_sales,
round(avg(sales)::numeric,2) as avg_sales,
		count(*) as total_item,
round(avg(cust_rating)::numeric,2) as avg_rating
from store_data
group by Outlet_Location_Type
order by total_sales;

--All Metrics by Outlet Type
select Outlet_Type,
	round(sum(sales)::numeric,2) as total_sales,
	round(avg(sales)::numeric,2) as avg_sales,
	count(*) as total_items,
	round(avg(cust_rating)::numeric,2) as avg_rating
from store_data
group by outlet_type;




