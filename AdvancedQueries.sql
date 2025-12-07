#Advanced Queries 
USE MusicAppDB;
#1. Most popular Genre
SELECT g.genre_name, AVG(s.popularity) AS avg_popularity
FROM Genre g
JOIN Song s ON g.genre_id = s.genre_id
GROUP BY g.genre_id
ORDER BY avg_popularity DESC 
LIMIT 1;

#2. Top Artist
SELECT a.name AS artist, SUM(s.popularity) AS total_popularity
FROM Artist a
JOIN Song s ON a.artist_id = s.artist_id 
GROUP BY a.artist_id
ORDER BY total_popularity DESC 
LIMIT 1;

#3. Playlist Total Duration
SELECT p.playlist_name, SUM(s.duration) AS total_duration
FROM Playlist p
JOIN Playlist_Songs ps ON ps.playlist_id = p.playlist_id
JOIN Song s ON s.song_id = ps.song_id
GROUP BY p.playlist_id;

#4. Most popular Song by each Artist 
SELECT a.name AS artist, s.title, s.popularity
FROM Artist a
JOIN Song s ON a.artist_id = s.artist_id
WHERE s.popularity = (
    SELECT MAX(s2.popularity)
    FROM Song s2
    WHERE s2.artist_id = a.artist_id
);

#5. Genre-Wise Song Count 
SELECT g.genre_name, COUNT(s.song_id) AS number_of_songs
FROM Genre g
LEFT JOIN Song s ON g.genre_id = s.genre_id
GROUP BY g.genre_id;

#6. Longest Songs
SELECT title, duration
FROM Song
ORDER BY duration DESC
LIMIT 3;

#7. Artist with more than 2 Songs
SELECT a.name AS artist, COUNT(s.song_id) AS total_songs
FROM Artist a
JOIN Song s ON a.artist_id = s.artist_id
GROUP BY a.artist_id
HAVING COUNT(s.song_id) > 1;

#8..Playlist-wise Most Popular Song
SELECT p.playlist_name, s.title, s.popularity
FROM Playlist p
JOIN Playlist_Songs ps ON p.playlist_id = ps.playlist_id
JOIN Song s ON ps.song_id = s.song_id
WHERE s.popularity = (
    SELECT MAX(s2.popularity)
    FROM Playlist_Songs ps2
    JOIN Song s2 ON ps2.song_id = s2.song_id
    WHERE ps2.playlist_id = p.playlist_id
);












