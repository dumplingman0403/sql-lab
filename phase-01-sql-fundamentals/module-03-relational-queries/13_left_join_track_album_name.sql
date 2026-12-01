select
	t."name" as track_name,
	a.title as album_title
from
	track t
join album a 
on
	t.album_id = a.album_id ;