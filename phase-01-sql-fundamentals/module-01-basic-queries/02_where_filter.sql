select
	c.first_name || ' ' || c.last_name as full_name,
	c.country ,
	c.email
from
	customer c 
where c.country in ('USA', 'Canada', 'Brazil');