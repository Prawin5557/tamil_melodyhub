
CREATE DATABASE tamil_melodyhub;
USE tamil_melodyhub;

CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    subscription_type ENUM('Free', 'Premium') DEFAULT 'Free'
);

CREATE TABLE Artists (
    artist_id INT AUTO_INCREMENT PRIMARY KEY,
    artist_name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE Songs (
    song_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    artist_id INT,
    genre VARCHAR(50),
    duration_sec INT,
    release_year INT,
    FOREIGN KEY (artist_id) REFERENCES Artists(artist_id)
);

CREATE TABLE Playlists (
    playlist_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    playlist_name VARCHAR(100),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Playlist_Songs (
    playlist_id INT,
    song_id INT,
    PRIMARY KEY (playlist_id, song_id),
    FOREIGN KEY (playlist_id) REFERENCES Playlists(playlist_id),
    FOREIGN KEY (song_id) REFERENCES Songs(song_id)
);

CREATE TABLE Song_Likes (
    user_id INT,
    song_id INT,
    liked_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, song_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (song_id) REFERENCES Songs(song_id)
);

INSERT INTO Users (username, email, subscription_type)
VALUES
('Arun', 'arun@example.com', 'Premium'),
('Priya', 'priya@example.com', 'Free'),
('Karthik', 'karthik@example.com', 'Free'),
('Anjali', 'anjali@example.com', 'Premium'),
('Vijay', 'vijay@example.com', 'Free'),
('Divya', 'divya@example.com', 'Premium'),
('Ravi', 'ravi@example.com', 'Free'),
('Sneha', 'sneha@example.com', 'Premium'),
('Manoj', 'manoj@example.com', 'Free'),
('Lakshmi', 'lakshmi@example.com', 'Premium');

INSERT INTO Artists (artist_name, country)
VALUES
('A.R. Rahman', 'India'),
('Anirudh Ravichander', 'India'),
('Sid Sriram', 'India'),
('Shreya Ghoshal', 'India'),
('S. P. Balasubrahmanyam', 'India'),
('K. S. Chithra', 'India'),
('Hariharan', 'India'),
('Vijay Yesudas', 'India'),
('Janaki', 'India'),
('Karthik', 'India');

INSERT INTO Songs (title, artist_id, genre, duration_sec, release_year)
VALUES
('Why This Kolaveri Di', 2, 'Pop', 200, 2011),
('Vaathi Coming', 2, 'Dance', 210, 2021),
('Thalli Pogathey', 3, 'Romantic', 250, 2016),
('Munbe Vaa', 4, 'Romantic', 230, 2007),
('Enna Sona', 10, 'Romantic', 230, 2016),
('Kandaen Kandaen', 5, 'Romantic', 245, 2007),
('Anbil Avan', 6, 'Pop', 215, 2018),
('Marana Mass', 2, 'Dance', 220, 2018),
('Vennilavum', 8, 'Romantic', 240, 2015),
('Pudhu Metro Rail', 6, 'Folk', 220, 2022),
('Kundakka Mandakka', 7, 'Folk', 210, 2019),
('Aalaporan Tamizhan', 1, 'Folk', 240, 2021),
('Adchithooku', 2, 'Dance', 230, 2019),
('Pookkal Pookkum', 3, 'Romantic', 250, 2009),
('Ennai Vittu', 4, 'Pop', 220, 2017),
('Yedho Mayakkam', 3, 'Romantic', 230, 2015),
('Anbil Avan 2', 6, 'Pop', 215, 2020),
('Kannamma', 1, 'Romantic', 245, 2010),
('Sooriyan', 7, 'Folk', 225, 2018),
('Unakkenna Venum Sollu', 5, 'Romantic', 235, 2012);

INSERT INTO Playlists (user_id, playlist_name)
VALUES
(1, 'Morning Vibes'),
(2, 'Workout Hits'),
(3, 'Chill Beats'),
(4, 'Romantic Classics'),
(5, 'Party Mix'),
(6, 'Focus Tunes'),
(7, 'Old School Hits'),
(8, 'Tamil Top 10'),
(9, 'Weekend Jams'),
(10, 'New Releases');

INSERT INTO Playlist_Songs (playlist_id, song_id)
VALUES
(1,1),(1,2),(1,3),
(2,4),(2,5),(2,6),
(3,7),(3,8),(3,9),
(4,10),(4,11),(4,12),
(5,13),(5,14),(5,15),
(6,16),(6,17),(6,18),
(7,19),(7,20),
(8,1),(8,5),(8,9),
(9,2),(9,6),(9,10),
(10,3),(10,7),(10,11);

INSERT INTO Song_Likes (user_id, song_id)
VALUES
(1,1),(1,2),(2,3),(2,4),(3,5),
(3,6),(4,7),(4,8),(5,9),(5,10),
(6,11),(6,12),(7,13),(7,14),(8,15),
(8,16),(9,17),(9,18),(10,19),(10,20),
(1,5),(2,6),(3,7),(4,8),(5,9),
(6,10),(7,11),(8,12),(9,13),(10,14);
