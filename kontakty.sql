PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Kategorie (
    Id    INTEGER PRIMARY KEY AUTOINCREMENT,
    Nazwa TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Kontakty (
    Id             INTEGER PRIMARY KEY AUTOINCREMENT,
    Imie           TEXT    NOT NULL CHECK (trim(Imie) <> ''),
    Nazwisko       TEXT    NOT NULL DEFAULT '',
    Telefon        TEXT    NOT NULL DEFAULT '',
    Email          TEXT    NOT NULL DEFAULT '',
    Adres          TEXT    NOT NULL DEFAULT '',
    DataUrodzenia  TEXT    NULL,  -- format RRRR-MM-DD np 2026-12-24
    KategoriaId    INTEGER NULL REFERENCES Kategorie(Id) ON DELETE SET NULL,
    Notatki        TEXT    NOT NULL DEFAULT '',
    Ulubiony       INTEGER NOT NULL DEFAULT 0 CHECK (Ulubiony IN (0, 1)),
    SciezkaZdjecia TEXT    NULL   -- ścieżka do pliku ze zdjęciem
);

INSERT OR IGNORE INTO Kategorie (Id, Nazwa) VALUES
    (1, 'Rodzina'),
    (2, 'Praca'),
    (3, 'Znajomi');

-- dane do testow 
INSERT OR IGNORE INTO Kontakty
    (Id, Imie, Nazwisko, Telefon, Email, Adres, DataUrodzenia, KategoriaId, Ulubiony)
VALUES
    (1, 'Anna',  'Nowak',      '+48 501 234 567', 'anna.nowak@email.com',       'ul. Długa 5, 30-001 Kraków',       '1990-03-22', 1, 0),
    (2, 'Jan',   'Kowalski',   '+48 502 345 678', 'jan.kowalski@email.com',     'ul. Kwiatowa 12, 00-001 Warszawa', '1995-12-16', 2, 1),
    (3, 'Piotr', 'Wiśniewski', '+48 503 456 789', 'piotr.wisniewski@email.com', 'ul. Morska 8, 80-001 Gdańsk',      '1988-07-04', 3, 0);
