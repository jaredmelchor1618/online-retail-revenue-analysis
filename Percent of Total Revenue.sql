

select
    country,
    sum(revenue) as Total_Revenue,
    round(sum(revenue) / (select sum(revenue) from clean_retail) * 100, 1) as Percent_of_Total
from clean_retail
group by country
order by Total_Revenue desc
limit 5