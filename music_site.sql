
-- Жанры
CREATE TABLE IF NOT EXISTS Genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Исполнители
CREATE TABLE IF NOT EXISTS Artists (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Альбомы
CREATE TABLE IF NOT EXISTS Albums (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER CHECK (release_year >= 1900)
);

-- Сборники
CREATE TABLE IF NOT EXISTS Compilations (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INTEGER CHECK (release_year >= 1900)
);

-- Треки
CREATE TABLE IF NOT EXISTS Tracks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    duration INTEGER NOT NULL CHECK (duration > 0),
    album_id INTEGER REFERENCES Albums(id) ON DELETE CASCADE
);

-- Связь исполнители-жанры
CREATE TABLE IF NOT EXISTS ArtistGenres (
    artist_id INTEGER REFERENCES Artists(id) ON DELETE CASCADE,
    genre_id INTEGER REFERENCES Genres(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, genre_id)
);

-- Связь исполнители-альбомы
CREATE TABLE IF NOT EXISTS ArtistAlbums (
    artist_id INTEGER REFERENCES Artists(id) ON DELETE CASCADE,
    album_id INTEGER REFERENCES Albums(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, album_id)
);

-- Связь сборники-треки
CREATE TABLE IF NOT EXISTS CompilationTracks (
    compilation_id INTEGER REFERENCES Compilations(id) ON DELETE CASCADE,
    track_id INTEGER REFERENCES Tracks(id) ON DELETE CASCADE,
    PRIMARY KEY (compilation_id, track_id)
);