-- Добавление жанров
INSERT INTO Genres (name) VALUES 
('Rock'), ('Pop'), ('Hip-Hop'), ('Electronic'), ('Jazz');

-- Добавление исполнителей
INSERT INTO Artists (name) VALUES 
('The Beatles'), ('Madonna'), ('Eminem'), ('Daft Punk'), ('Miles Davis');

-- Добавление связей исполнителей и жанров
INSERT INTO ArtistGenres (artist_id, genre_id) VALUES 
(1, 1), (1, 2), -- The Beatles (Rock, Pop)
(2, 2),         -- Madonna (Pop)
(3, 3),         -- Eminem (Hip-Hop)
(4, 4),         -- Daft Punk (Electronic)
(5, 5),         -- Miles Davis (Jazz)
(4, 1);         -- Daft Punk также играет Rock

-- Добавление альбомов
INSERT INTO Albums (title, release_year) VALUES 
('Abbey Road', 1969),
('Like a Virgin', 1984),
('The Marshall Mathers LP', 2000),
('Random Access Memories', 2013),
('Kind of Blue', 1959),
('Discovery', 2001);

-- Добавление связей альбомов и исполнителей
INSERT INTO AlbumArtists (album_id, artist_id) VALUES 
(1, 1),    -- Abbey Road - The Beatles
(2, 2),    -- Like a Virgin - Madonna
(3, 3),    -- The Marshall Mathers LP - Eminem
(4, 4),    -- Random Access Memories - Daft Punk
(5, 5),    -- Kind of Blue - Miles Davis
(6, 4),    -- Discovery - Daft Punk
(4, 1);    -- Random Access Memories - также The Beatles (коллаборация)

-- Добавление треков
INSERT INTO Tracks (title, duration, album_id) VALUES 
('Come Together', 259, 1),
('Something', 182, 1),
('Like a Virgin', 220, 2),
('Material Girl', 244, 2),
('The Real Slim Shady', 284, 3),
('Stan', 404, 3),
('Get Lucky', 369, 4),
('Instant Crush', 337, 4),
('So What', 562, 5),
('Freddie Freeloader', 589, 5),
('One More Time', 320, 6),
('Harder, Better, Faster, Stronger', 224, 6),
('My Generation', 227, 1),
('Lucky Star', 357, 2),
('My Name Is', 268, 3),
('Unreleased Demo', 180, 1),
('B-side Track', 195, 2),
('Instrumental Version', 320, 3);

-- Добавление сборников
INSERT INTO Compilations (title, release_year) VALUES 
('Greatest Hits of 20th Century', 1999),
('Pop Divas Collection', 2018),
('Hip-Hop Classics', 2019),
('Electronic Dance Music', 2020),
('Jazz Masters', 2021),
('Rock Legends', 2022);

-- Добавление связей сборников и треков
INSERT INTO CompilationTracks (compilation_id, track_id) VALUES 
(1, 1), (1, 3), (1, 9),   -- Greatest Hits
(2, 3), (2, 4), (2, 14),  -- Pop Divas
(3, 5), (3, 6), (3, 15),  -- Hip-Hop Classics
(4, 7), (4, 8), (4, 11), (4, 12),  -- Electronic Dance
(5, 9), (5, 10),          -- Jazz Masters
(6, 1), (6, 2), (6, 13),  -- Rock Legends
(2, 7),                   -- Pop Divas + Get Lucky
(3, 12);                  -- Hip-Hop Classics + Harder Better

-- Добавим тестовые треки для проверки работы исправлений
INSERT INTO Tracks (title, duration, album_id) VALUES 
-- Должны попасть в выборку:
('my own', 200, 1),
('own my', 200, 1), 
('my', 200, 1),
('oh my god', 200, 1),
('мой собственный', 200, 1),
('собственный мой', 200, 1),
('мой', 200, 1),
('о мой бог', 200, 1),

-- НЕ должны попасть в выборку:
('myself', 200, 1),
('by myself', 200, 1),
('bemy self', 200, 1),
('myself by', 200, 1),
('by myself by', 200, 1),
('beemy', 200, 1),
('premyne', 200, 1),
('мойсобственный', 200, 1),
('собственныймой', 200, 1);