create table if not exists artist (
artist_id SERIAL primary key,
name VARCHAR(60) not null
);

create table if not exists genre (
genre_id SERIAL primary key,
name VARCHAR(60) not null
);

create table if not exists artist_genre (
artist_id INTEGER references artist(artist_id),
genre_id INTEGER references genre(genre_id),
constraint pk_artist_genre_id primary key (artist_id, genre_id)
);

create table if not exists album (
album_id SERIAL primary key,
name VARCHAR(60) not null,
relese_year DATE not null
);

create table if not exists artist_album (
artist_id INTEGER references artist(artist_id),
album_id INTEGER references album(album_id),
constraint pk_artist_album_id primary key (artist_id, album_id)
);

create table if not exists collection (
collection_id SERIAL primary key,
name VARCHAR(60) not null,
relese_year DATE not null
);

create table if not exists track (
track_id SERIAL primary key,
album_id INTEGER not null references album(album_id),
name VARCHAR(60) not null,
duration time not null
);

create table if not exists track_collection (
track_id INTEGER references track(track_id),
collection_id INTEGER references collection(collection_id),
constraint pk_track_collection_id primary key (track_id, collection_id)
);

alter table track drop column duration;

alter table track add column duration INTEGER not null CONSTRAINT track_max_duration CHECK (duration < 600);

alter table album rename relese_year to release_year;

alter table collection rename relese_year to release_year;

alter table genre add constraint genre_unique unique (name);
