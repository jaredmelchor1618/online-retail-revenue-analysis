/*
Show the description and total revenue, biggest first. 
Hint: you already know SUM and GROUP BY; you'll need LIMIT too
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