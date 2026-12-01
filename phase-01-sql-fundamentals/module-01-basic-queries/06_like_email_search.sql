select
	c.customer_id ,
	c.first_name ,
	c.last_name ,
	c.email
from
	customer c
where
	c.email like '%gmail%' ;