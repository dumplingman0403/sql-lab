select
	t."name" as track_name,
	al.title as album_title ,
	ar."name" as artist_name
from
	track t
join album al 
on
	t.album_id = al.album_id
join artist ar 
on
	al.artist_id = ar.artist_id
