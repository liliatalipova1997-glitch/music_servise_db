

--Задание 2
--Название и продолжительность самого длительного трека.
select name, duration from track
where duration = (select MAX(duration) from track);

--select name, duration from track
--order by duration DESC
--limit 1;

--Название треков, продолжительность которых не менее 3,5 минут.
select name, duration from track
where duration >= 3.5*60;

--Названия сборников, вышедших в период с 2018 по 2020 год включительно.
select name, release_year from collection
where release_year between '2018-01-01' and '2020-12-31';

--Исполнители, чьё имя состоит из одного слова.
select name from artist
where name not like '% %';

--Название треков, которые содержат слово «мой» или «my».
select name from track
where name Ilike 'my %' or name Ilike '% my' or name Ilike '% my %' or name Ilike 'my' 
or name Ilike 'мой %' or name Ilike '% мой' or name Ilike '% мой %' or name Ilike 'мой';

select name from track
where string_to_array(LOWER(name), ' ') && ARRAY['my', 'мой']; 

select name from track
where name ~* '^(my |мой )' or name ~* '( my| мой)$' or name ~* '( my | мой )' or name ~* '^(my|мой)$';
 

--Задание 3
--Количество исполнителей в каждом жанре.
select genre.name, count(artist_id) AS artist_count
from genre
join artist_genre on genre.genre_id = artist_genre.genre_id
group by genre.name;

--Количество треков, вошедших в альбомы 2019–2020 годов.
select count(track_id) AS track_count
from track t
join album a on t.album_id = a.album_id
where release_year between '2019-01-01' and '2020-12-31';

--Средняя продолжительность треков по каждому альбому.
select a.name, AVG(t.duration) as avg_duration
from album a
join track t on a.album_id = t.album_id
group by a.name;

--Все исполнители, которые не выпустили альбомы в 2020 году.
select artist.name
from artist
where artist.name not in (
select artist.name from artist
join artist_album on artist.artist_id = artist_album.artist_id
join album on album.album_id = artist_album.album_id
where album.release_year between '2020-01-01' and '2020-12-31');

--Названия сборников, в которых присутствует конкретный исполнитель (выберите его сами).
select collection.name
from collection
join track_collection on collection.collection_id = track_collection.collection_id
join track on track.track_id = track_collection.track_id
join album on album.album_id = track.album_id
join artist_album on album.album_id = artist_album.album_id
join artist on artist.artist_id = artist_album.artist_id
group by collection.name, artist.name
having artist.name = 'Эминем';


--Задание 4(необязательное)
--Названия альбомов, в которых присутствуют исполнители более чем одного жанра.
select distinct album.name album_name
from album
join artist_album on album.album_id = artist_album.album_id
join artist on artist.artist_id = artist_album.artist_id
join artist_genre on artist.artist_id = artist_genre.artist_id
join genre on genre.genre_id = artist_genre.genre_id
group by artist.artist_id, album.name
having count(genre.genre_id) > 2;

--Наименования треков, которые не входят в сборники.
select track.name track_name
from track
where track.name not in (
select track.name from track
join track_collection on track.track_id = track_collection.track_id
join collection on collection.collection_id = track_collection.collection_id
);

--Исполнитель или исполнители, написавшие самый короткий по продолжительности трек, 
--теоретически таких треков может быть несколько.
Select artist.name artist_name 
from artist
join artist_album on artist.artist_id = artist_album.artist_id
join album on album.album_id = artist_album.album_id
join track on track.album_id = album.album_id
where track.duration = (select MIN(duration) from track);

--Названия альбомов, содержащих наименьшее количество треков.
select album.name, count(track.album_id)
from album
full join track on track.album_id = album.album_id
where track.album_id in (
select track.album_id from track group by track.album_id 
having count(track.album_id) =
(select count(track.album_id) from track group by track.album_id order by count limit 1)
)
group by album.name;


