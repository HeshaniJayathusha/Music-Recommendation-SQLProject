USE MusicAppDB;
#1.All songs with artist and genre
SELECT s.title, a.name AS artist, g.genre_name AS genre
FROM Song s 
JOIN Artist a ON s.artist_id = a.artist_id
JOIN Genre g ON s.genre_id = g.genre_id;

#2. Most popular songs
SELECT title, popularity
FROM Song
ORDER BY popularity DESC
LIMIT 5;

#Songs by Genre
SELECT s.title, g.genre_name
FROM Song s
JOIN Genre g ON s.genre_id = g.genre_id
WHERE g.genre_name = 'Pop';

#Songs in a playlist
SELECT P.playlist_name, s.title
FROM Playlist p
JOIN Playlist_Songs ps ON p.playlist_id = ps.playlist_id
JOIN Song s ON ps.song_id = s.song_id
WHERE p.playlist_name = 'Top Hits';



