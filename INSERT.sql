insert into artist (name)
values ('Тейлор Свифт');

insert into artist (name)
values ('Рианна');

insert into artist (name)
values ('Эминем');

insert into artist (name)
values ('Майлз Дэвис');

insert into genre
values (1, 'Поп');

insert into genre
values (2, 'Хип-хоп');

insert into genre
values (3, 'Регги');

insert into genre
values (4, 'Джаз');

insert into album (name, release_year)
values ('The Life of a Showgirl', '2025-10-03');

insert into album (name, release_year)
values ('Anti', '2016-01-28');

insert into album (name, release_year)
values ('Recovery', '2010-06-21');

insert into album (name, release_year)
values ('Kind of Blue', '1959-03-02');

insert into track (album_id, name, duration) values 
(1, 'The Fate of Ophelia', 226),
(1, 'Elizabeth Taylor', 208),
(1, 'Opalite', 235);

insert into track (album_id, name, duration) values 
(2, 'Kiss It Better', 253),
(2, 'Work', 219),
(2, 'Needed Me', 191),
(2, 'Yeah, I Said It', 132);

insert into track (album_id, name, duration) values 
(3, 'Love the Way You Lie', 263),
(3, 'Cold Wind Blows', 304),
(3, 'W.T.P.', 238),
(3, 'Not Afraid', 248);

insert into collection (name, release_year) values 
('Любимое', '2026-01-01'), 
('Хип-хоп', '2026-01-01'),
('Поп', '2026-01-01'),
('Регги и Джаз', '2026-01-01');

insert into artist_album (artist_id, album_id) values 
(1, 1),
(2, 2),
(3, 3),
(4, 4);

insert into artist_genre (artist_id, genre_id) values 
(1, 1),
(2, 1), (2, 2), (2, 3),
(3, 2),
(4, 4);

insert into track_collection (track_id, collection_id) values 
(1, 1), (2, 1), (3, 1), (4, 1), (5, 1), (6, 1), (7, 1), (8, 1), (9, 1), (10, 1), (11, 1),
(4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2),
(1, 3), (2, 3), (3, 3), (4, 3),(5, 3), (6, 3), (7, 3),
(4, 4), (5, 4), (6, 4), (7, 4);

insert into album (name, release_year)
values ('Music to Be Murdered By', '2020-01-17');

insert into artist_album (artist_id, album_id) values 
(3, 5);

insert into track (album_id, name, duration) values 
(5, 'Godzilla', 211),
(5, 'Unaccommodating', 217),
(5, 'Those Kinda my Night.', 178);

update collection
set release_year = '2018-01-01'
where collection_id = 1;

update collection
set release_year = '2019-01-01'
where collection_id = 2;

insert into artist (name)
values ('Queen');

insert into album (name, release_year)
values ('My', '2026-01-17');

insert into track (album_id, name, duration) values 
(6, 'my own', 211), (6, 'own my', 211), (6, 'my', 211), (6, 'oh my god', 211),
(6, 'myself', 211),
(6, 'by myself', 211),
(6, 'bemy self', 211),
(6, 'myself by', 211),
(6, 'by myself by', 211),
(6, 'beemy', 211),
(6, 'premyne', 211);

select * from track;

insert into artist_album (artist_id, album_id) values 
(2, 3);


