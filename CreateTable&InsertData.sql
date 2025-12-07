CREATE DATABASE MusicAppDB;
USE MusicAppDB;

#Artist table
CREATE TABLE Artist(
   artist_id INT auto_increment PRIMARY KEY,
   name VARCHAR(100),
   country VARCHAR(50)
);

#Genre table
CREATE TABLE Genre(
    genre_id INT auto_increment PRIMARY KEY,
    genre_name VARCHAR(50)
);

#Song table
CREATE TABLE Song(
  song_id INT auto_increment PRIMARY KEY,
  title VARCHAR(150),
  artist_id INT,
  genre_id INT,
  release_year INT,
  duration INT,
  popularity INT,
  FOREIGN KEY (artist_id) REFERENCES Artist(artist_id),
  FOREIGN KEY (genre_id) REFERENCES Genre (genre_id)
);

#Playlist table
CREATE TABLE Playlist(
   playlist_id INT auto_increment PRIMARY KEY,
   playlist_name VARCHAR(100),
   created_data DATE
);

#Playlist_Songs table
CREATE TABLE Playlist_Songs(
    id INT auto_increment PRIMARY KEY,
    playlist_id INT,
    song_id INT,
    FOREIGN KEY(playlist_id) REFERENCES Playlist(playlist_id),
    FOREIGN KEY(song_id) REFERENCES Song(song_id)
);

#Artist data
INSERT INTO Artist(name, country) VALUES
('ED Sheeran', 'UK'),
('Taylor Swift', 'USA'),
('The Weekend', 'Canada'),
('Adele', 'UK'),
('Arijit Singh', 'India');

#Genre data
INSERT INTO Genre(genre_name) VALUES
('Pop'),('R&B'),('Hip Pop'),('Rock'),('Classical');

#Song data
INSERT INTO Song (title, artist_id, genre_id, release_year, duration, popularity) VALUES
('Shape of You', 1, 1, 2017, 240, 95),
('Perfect', 1, 1, 2017, 263, 90),
('Blinding Lights', 3, 2, 2019, 200, 98),
('Save Your Tears', 3, 2, 2020, 215, 92),
('Hello', 4, 1, 2015, 300, 89),
('Rolling in the Deep', 4, 1, 2011, 228, 93),
('Love Story', 2, 1, 2008, 235, 87),
('All Too Well', 2, 1, 2012, 330, 94),
('Tum Hi Ho', 5, 5, 2013, 261, 88);

#Playlist data
INSERT INTO Playlist (playlist_name, created_data) VALUES
('Top Hits', '2024-01-01'),
('Romantic Vibes', '2024-02-14'),
('Workout Mix', '2024-03-10');

#Playlist Songs data
INSERT INTO Playlist_Songs (playlist_id, song_id) VALUES
(1, 1),(1, 3),(1, 4),(1, 6),
(2, 2),(2, 7),(2, 9),
(3, 1),(3, 3),(3, 4);

SHOW TABLES;
SELECT * FROM Artist;
SELECT * FROM Genre;
SELECT * FROM Playlist;
SELECT * FROM Playlist_Songs;
SELECT * FROM Song;
