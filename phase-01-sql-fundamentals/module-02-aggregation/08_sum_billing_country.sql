select
	i.billing_country ,
	SUM(i.total) as revenue
from
	invoice i
group by
	i.billing_country 
order by
	revenue desc ;