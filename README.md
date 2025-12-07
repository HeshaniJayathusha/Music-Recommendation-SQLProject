🎵 Music App Database Project (SQL Only)

📌 Overview:

This project is a complete SQL-based database system designed for a Music Application.
It includes:

Database schema design

Creating tables

Inserting sample data

Running basic and advanced SQL queries


✨Only SQL is used in this project.

🗄 Database Tables

1. Artist – Stores artist information

2. Genre – Stores music genres

3. Song – Stores song details and links to artist & genre

4. Playlist – Stores playlist information

5. Playlist_Songs – Many-to-Many relationship between songs and playlists


🧱 Database Schema Summary

1.Artist

artist_id (Primary Key)

name


2.Genre

genre_id (Primary Key)

genre_name


3.Song

song_id (Primary Key)

title

artist_id (Foreign Key → Artist)

genre_id (Foreign Key → Genre)

duration

popularity


4.Playlist

playlist_id (Primary Key)

playlist_name


5.Playlist_Songs

playlist_id (Foreign Key → Playlist)

song_id (Foreign Key → Song)


🔍 Basic SQL Queries:

View all songs

Join songs with artist and genre

Filter songs by genre

Sort songs by popularity

Count songs per genre


🚀 Advanced SQL Queries:

Find the most popular genre

Find the artist with the highest number of songs

Calculate total duration of a playlist

Songs with above-average popularity

Analytics using GROUP BY, HAVING, JOIN, and subqueries

⚙ How to Run the Project

1. Import the database

Open MySQL Workbench and run:

create_tables.sql

insert_data.sql


2. Execute queries

Simple queries → basic_queries.sql

Advanced analytical queries → advanced_queries.sql


📈 Project Outcome:

Fully functional SQL-only Music Database

Proper table relationships implemented with foreign keys

Advanced SQL analytical queries included