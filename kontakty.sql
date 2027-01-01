PRAGMA foreign_keys = ON; -- obsługa kluczy obcych

-- Tabela z kategoriami kontaktów
CREATE TABLE IF NOT EXISTS kategorie (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nazwa TEXT NOT NULL UNIQUE
);

-- Tabela z kontaktami (domyślnie pusta)
CREATE TABLE IF NOT EXISTS kontakty (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    imie TEXT NOT NULL,
    nazwisko TEXT NOT NULL,
    telefon TEXT,
    email TEXT,
    ulica TEXT,
    kod_pocztowy TEXT,
    miasto TEXT,
    data_urodzenia TEXT, -- format RRRR-MM-DD, np. 1995-12-16
    kategoria_id INTEGER,
    notatki TEXT,
    czy_ulubiony INTEGER NOT NULL DEFAULT 0, -- 0 = nie, 1 = tak
    zdjecie_sciezka TEXT, -- ścieżka do pliku ze zdjęciem
    FOREIGN KEY (kategoria_id) REFERENCES kategorie(id) ON DELETE SET NULL
);

-- Podstawowe kategorie
INSERT INTO kategorie (nazwa) VALUES ('Rodzina');
INSERT INTO kategorie (nazwa) VALUES ('Praca');
INSERT INTO kategorie (nazwa) VALUES ('Znajomi');
INSERT INTO kategorie (nazwa) VALUES ('Inne');
