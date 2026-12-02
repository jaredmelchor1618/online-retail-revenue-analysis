/*
Show the description and total revenue
*/
select
	stock_code,
    max(description) as Product,
    sum(revenue) as Total_Revenue
from clean_retail
group by
	stock_code
order by Total_Revenue desc
limit 10
