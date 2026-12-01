select
	i.billing_country ,
	SUM(i.total) as revenue
from
	invoice i
group by
	i.billing_country
having  
	sum(i.total) > 100
order by
	revenue desc ;