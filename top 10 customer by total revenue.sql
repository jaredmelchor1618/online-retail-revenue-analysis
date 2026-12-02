/*
 top 10 customers by total revenue, biggest first. 
*/
select
	customer_id,
    sum(revenue) as Total_revenue,
    round(sum(revenue)/ (select sum(revenue) from clean_retail
    where customer_id is not null)* 100,1) as Percent_of_total
from clean_retail
where Customer_id is not null
group by
	customer_id
order by Total_revenue desc
limit 10
