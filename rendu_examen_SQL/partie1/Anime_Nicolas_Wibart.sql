-- ============================================================
-- EXAM.SQL – MLD ANIME (tables + données + liaisons + requêtes)
-- ============================================================

-- =========================
-- RESET DES TABLES
-- =========================
DROP TABLE IF EXISTS Anime_Studio;
DROP TABLE IF EXISTS Anime_Producer;
DROP TABLE IF EXISTS Anime_Genre;
DROP TABLE IF EXISTS Studio;
DROP TABLE IF EXISTS Producer;
DROP TABLE IF EXISTS Genre;
DROP TABLE IF EXISTS Anime;

-- =========================
-- TABLE PRINCIPALE
-- =========================
CREATE TABLE Anime (
    IdAnime INT PRIMARY KEY,
    English_NameAnime VARCHAR(255) NOT NULL,
    ScoreAnime NUMERIC(4,2),
    TypeAnime VARCHAR(50),
    EpisodesAnime INT,
    Aired_fromAnime DATE,
    Aired_toAnime DATE,
    PremieredAnime VARCHAR(50),
    SourceAnime VARCHAR(50),
    DurationAnime VARCHAR(50),
    RatingAnime VARCHAR(100),
    RankedAnime NUMERIC,
    PopularityAnime INT
);

-- =========================
-- TABLES DE RÉFÉRENCE
-- =========================
CREATE TABLE Genre (
    IdGenre SERIAL PRIMARY KEY,
    LabelGenre VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Producer (
    IdProducer SERIAL PRIMARY KEY,
    NameProducer VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Studio (
    IdStudio SERIAL PRIMARY KEY,
    NameStudio VARCHAR(100) UNIQUE NOT NULL
);

-- =========================
-- TABLES DE LIAISON
-- =========================
CREATE TABLE Anime_Genre (
    IdAnime INT REFERENCES Anime(IdAnime) ON DELETE CASCADE,
    IdGenre INT REFERENCES Genre(IdGenre) ON DELETE CASCADE,
    PRIMARY KEY (IdAnime, IdGenre)
);

CREATE TABLE Anime_Producer (
    IdAnime INT REFERENCES Anime(IdAnime) ON DELETE CASCADE,
    IdProducer INT REFERENCES Producer(IdProducer) ON DELETE CASCADE,
    PRIMARY KEY (IdAnime, IdProducer)
);

CREATE TABLE Anime_Studio (
    IdAnime INT REFERENCES Anime(IdAnime) ON DELETE CASCADE,
    IdStudio INT REFERENCES Studio(IdStudio) ON DELETE CASCADE,
    PRIMARY KEY (IdAnime, IdStudio)
);

-- =========================
-- INSERTIONS : ANIME
-- =========================
INSERT INTO Anime VALUES
(1, 'Cowboy Bebop', 8.78, 'TV', 26, '1998-04-03', '1999-04-24', 'Spring 1998', 'Original', '24 min per ep', 'R - 17+', 28, 39),
(2, 'Cowboy Bebop: The Movie', 8.39, 'Movie', 1, '2001-09-01', NULL, NULL, 'Original', '1 hr 55 min', 'R - 17+', 159, 518),
(3, 'Naruto', 7.91, 'TV', 220, '2002-10-03', '2007-02-08', 'Fall 2002', 'Manga', '23 min per ep', 'PG-13', 660, 8),
(4, 'One Piece', 8.52, 'TV', NULL, '1999-10-20', NULL, 'Fall 1999', 'Manga', '24 min', 'PG-13', 95, 31),
(5, 'Mobile Suit Gundam SEED', 7.79, 'TV', 50, '2002-10-05', '2003-09-27', 'Fall 2002', 'Original', '24 min per ep', 'R - 17+', 850, 1057),
(6, 'Mobile Suit Gundam SEED Destiny', 7.22, 'TV', 50, '2004-10-09', '2005-10-01', 'Fall 2004', 'Original', '24 min per ep', 'R - 17+', 2687, 1530);

-- =========================
-- INSERTIONS : GENRES
-- =========================
INSERT INTO Genre (LabelGenre) VALUES
('Action'),
('Adventure'),
('Drama'),
('Sci-Fi'),
('Space'),
('Shounen'),
('Military');

-- =========================
-- INSERTIONS : PRODUCERS
-- =========================
INSERT INTO Producer (NameProducer) VALUES
('Bandai Visual'),
('TV Tokyo'),
('Shueisha'),
('Fuji TV'),
('Sotsu'),
('Sony Music Entertainment'),
('Sunrise'); -- Producer présent dans le dataset (Movie)

-- =========================
-- INSERTIONS : STUDIOS
-- =========================
INSERT INTO Studio (NameStudio) VALUES
('Sunrise'),
('Bones'),
('Studio Pierrot'),
('Toei Animation');

-- ============================================================
-- LIAISONS (VERSION LISIBLE : sans IDs “magiques”)
-- ============================================================

-- =========================
-- LIAISONS : ANIME ↔ GENRE
-- =========================
-- 1 Cowboy Bebop : Action, Adventure, Drama, Sci-Fi, Space
INSERT INTO Anime_Genre (IdAnime, IdGenre)
SELECT 1, IdGenre FROM Genre
WHERE LabelGenre IN ('Action','Adventure','Drama','Sci-Fi','Space');

-- 2 Cowboy Bebop: The Movie : Action, Drama, Sci-Fi, Space
INSERT INTO Anime_Genre (IdAnime, IdGenre)
SELECT 2, IdGenre FROM Genre
WHERE LabelGenre IN ('Action','Drama','Sci-Fi','Space');

-- 3 Naruto : Action, Adventure, Shounen
INSERT INTO Anime_Genre (IdAnime, IdGenre)
SELECT 3, IdGenre FROM Genre
WHERE LabelGenre IN ('Action','Adventure','Shounen');

-- 4 One Piece : Action, Adventure, Shounen
INSERT INTO Anime_Genre (IdAnime, IdGenre)
SELECT 4, IdGenre FROM Genre
WHERE LabelGenre IN ('Action','Adventure','Shounen');

-- 5 Gundam SEED : Action, Drama, Military, Sci-Fi, Space
INSERT INTO Anime_Genre (IdAnime, IdGenre)
SELECT 5, IdGenre FROM Genre
WHERE LabelGenre IN ('Action','Drama','Military','Sci-Fi','Space');

-- 6 Gundam SEED Destiny : Action, Drama, Military, Sci-Fi, Space
INSERT INTO Anime_Genre (IdAnime, IdGenre)
SELECT 6, IdGenre FROM Genre
WHERE LabelGenre IN ('Action','Drama','Military','Sci-Fi','Space');

-- =========================
-- LIAISONS : ANIME ↔ PRODUCER
-- =========================
-- 1 Cowboy Bebop : Bandai Visual
INSERT INTO Anime_Producer (IdAnime, IdProducer)
SELECT 1, IdProducer FROM Producer
WHERE NameProducer IN ('Bandai Visual');

-- 2 Movie : Sunrise, Bandai Visual
INSERT INTO Anime_Producer (IdAnime, IdProducer)
SELECT 2, IdProducer FROM Producer
WHERE NameProducer IN ('Sunrise','Bandai Visual');

-- 3 Naruto : TV Tokyo, Shueisha
INSERT INTO Anime_Producer (IdAnime, IdProducer)
SELECT 3, IdProducer FROM Producer
WHERE NameProducer IN ('TV Tokyo','Shueisha');

-- 4 One Piece : Fuji TV, Shueisha
INSERT INTO Anime_Producer (IdAnime, IdProducer)
SELECT 4, IdProducer FROM Producer
WHERE NameProducer IN ('Fuji TV','Shueisha');

-- 5 Gundam SEED : Sotsu, Sony Music Entertainment
INSERT INTO Anime_Producer (IdAnime, IdProducer)
SELECT 5, IdProducer FROM Producer
WHERE NameProducer IN ('Sotsu','Sony Music Entertainment');

-- 6 Gundam SEED Destiny : Sotsu, Sony Music Entertainment
INSERT INTO Anime_Producer (IdAnime, IdProducer)
SELECT 6, IdProducer FROM Producer
WHERE NameProducer IN ('Sotsu','Sony Music Entertainment');

-- =========================
-- LIAISONS : ANIME ↔ STUDIO
-- =========================
-- 1 Cowboy Bebop : Sunrise
INSERT INTO Anime_Studio (IdAnime, IdStudio)
SELECT 1, IdStudio FROM Studio WHERE NameStudio = 'Sunrise';

-- 2 Movie : Bones
INSERT INTO Anime_Studio (IdAnime, IdStudio)
SELECT 2, IdStudio FROM Studio WHERE NameStudio = 'Bones';

-- 3 Naruto : Studio Pierrot
INSERT INTO Anime_Studio (IdAnime, IdStudio)
SELECT 3, IdStudio FROM Studio WHERE NameStudio = 'Studio Pierrot';

-- 4 One Piece : Toei Animation
INSERT INTO Anime_Studio (IdAnime, IdStudio)
SELECT 4, IdStudio FROM Studio WHERE NameStudio = 'Toei Animation';

-- 5 Gundam SEED : Sunrise
INSERT INTO Anime_Studio (IdAnime, IdStudio)
SELECT 5, IdStudio FROM Studio WHERE NameStudio = 'Sunrise';

-- 6 Gundam SEED Destiny : Sunrise
INSERT INTO Anime_Studio (IdAnime, IdStudio)
SELECT 6, IdStudio FROM Studio WHERE NameStudio = 'Sunrise';