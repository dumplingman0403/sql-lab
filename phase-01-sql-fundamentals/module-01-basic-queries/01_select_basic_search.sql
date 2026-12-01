select
	c.customer_id ,
	c.first_name ,
	c.last_name ,
	c.country ,
	c.email
from
	customer c 
order by c.last_name ;