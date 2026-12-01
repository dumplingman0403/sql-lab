with track_album as (
select
	t."name" ,
	a.title,
	a.artist_id
from
	track t
join album a
	on
	t.album_id = a.album_id 
)


select
	t.name as track_name,
	t.title as album_title,
	a."name" as artist_name
from
	track_album t
join artist a 
on
	t.artist_id = a.artist_id 
;
