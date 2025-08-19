-- Задание 2

-- 1. Название и продолжительность самого длительного трека
SELECT title, duration 
FROM Tracks 
ORDER BY duration DESC 
LIMIT 1;

-- 2. Название треков, продолжительность которых не менее 3,5 минут (210 секунд)
SELECT title 
FROM Tracks 
WHERE duration >= 210;

-- 3. Названия сборников, вышедших в период с 2018 по 2020 год включительно
SELECT title 
FROM Compilations 
WHERE release_year BETWEEN 2018 AND 2020;

-- 4. Исполнители, чьё имя состоит из одного слова
SELECT name 
FROM Artists 
WHERE name NOT LIKE '% %';

-- 5. Название треков, которые содержат слово «мой» или «my»
SELECT title 
FROM Tracks 
WHERE 
    string_to_array(LOWER(title), ' ') && ARRAY['my', 'мой'] OR
    string_to_array(LOWER(title), ' ') && ARRAY['my'] OR
    string_to_array(LOWER(title), ' ') && ARRAY['мой'];


-- Задание 3

-- 1. Количество исполнителей в каждом жанре
SELECT g.name, COUNT(ag.artist_id) as artist_count
FROM Genres g
LEFT JOIN ArtistGenres ag ON g.id = ag.genre_id
GROUP BY g.name
ORDER BY artist_count DESC;

-- 2. Количество треков, вошедших в альбомы 2019–2020 годов
SELECT COUNT(t.id) as track_count
FROM Tracks t
JOIN Albums a ON t.album_id = a.id
WHERE a.release_year BETWEEN 2019 AND 2020;

-- 3. Средняя продолжительность треков по каждому альбому
SELECT a.title, AVG(t.duration) as avg_duration
FROM Albums a
JOIN Tracks t ON a.id = t.album_id
GROUP BY a.title
ORDER BY avg_duration DESC;

-- 4. Все исполнители, которые не выпустили альбомы в 2020 году
SELECT DISTINCT ar.name
FROM Artists ar
WHERE ar.id NOT IN (
    SELECT aa.artist_id
    FROM AlbumArtists aa
    JOIN Albums al ON aa.album_id = al.id
    WHERE al.release_year = 2020
);

-- 5. Названия сборников, в которых присутствует конкретный исполнитель (Daft Punk)
SELECT DISTINCT c.title
FROM Compilations c
JOIN CompilationTracks ct ON c.id = ct.compilation_id
JOIN Tracks t ON ct.track_id = t.id
JOIN Albums a ON t.album_id = a.id
JOIN AlbumArtists aa ON a.id = aa.album_id
JOIN Artists ar ON aa.artist_id = ar.id
WHERE ar.name = 'Daft Punk';


-- Задание 4

-- 1. Названия альбомов, в которых присутствуют исполнители более чем одного жанра
SELECT DISTINCT a.title
FROM Albums a
JOIN AlbumArtists aa ON a.id = aa.album_id
JOIN Artists ar ON aa.artist_id = ar.id
JOIN (
    SELECT artist_id, COUNT(*) as genre_count
    FROM ArtistGenres
    GROUP BY artist_id
    HAVING COUNT(*) > 1
) multi_genre ON ar.id = multi_genre.artist_id;

-- 2. Наименования треков, которые не входят в сборники
SELECT t.title
FROM Tracks t
LEFT JOIN CompilationTracks ct ON t.id = ct.track_id
WHERE ct.track_id IS NULL;

-- 3. Исполнитель или исполнители, написавшие самый короткий по продолжительности трек
SELECT ar.name
FROM Artists ar
JOIN AlbumArtists aa ON ar.id = aa.artist_id
JOIN Albums a ON aa.album_id = a.id
JOIN Tracks t ON a.id = t.album_id
WHERE t.duration = (SELECT MIN(duration) FROM Tracks);

-- 4. Названия альбомов, содержащих наименьшее количество треков
SELECT a.title, COUNT(t.id) as track_count
FROM Albums a
JOIN Tracks t ON a.id = t.album_id
GROUP BY a.title
HAVING COUNT(t.id) = (
    SELECT COUNT(t.id) as cnt
    FROM Albums a
    JOIN Tracks t ON a.id = t.album_id
    GROUP BY a.title
    ORDER BY cnt
    LIMIT 1
);