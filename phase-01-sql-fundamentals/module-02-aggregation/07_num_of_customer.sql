select
	c.country ,
	count(*) as customer_count
from
	customer c
group by
	c.country
order by
	customer_count desc ;