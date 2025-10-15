# 🎶 Tamil MelodyHub - MySQL Music Database Project

## 📖 Overview
**Tamil MelodyHub** is a relational database project built using **MySQL**, inspired by Tamil music and streaming platforms like **Spotify**.  
It manages users, artists, songs, playlists, and song likes — a perfect project to demonstrate real-world SQL database design and development skills.

---

## 🧩 Features
- 👤 Manage users (Free / Premium)
- 🎤 Maintain artist profiles
- 🎵 Store Tamil songs with genres, durations, and release years
- 📀 Create and manage playlists
- ❤️ Track song likes by users
- 🔗 Implement many-to-many relationships using join tables

---

## 🗄️ Database Schema
| Table Name | Description |
|-------------|--------------|
| **Users** | Stores user details and subscription type |
| **Artists** | Contains artist names and country info |
| **Songs** | Stores song details linked to artists |
| **Playlists** | User-created playlists with timestamps |
| **Playlist_Songs** | Connects playlists with songs (many-to-many) |
| **Song_Likes** | Tracks which**_**
