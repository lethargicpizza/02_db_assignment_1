-- Tvättråd (jfr tvättlappen)
CREATE TABLE IF NOT EXISTS WashRecommendation (
    WashRecommendationID INTEGER PRIMARY KEY AUTOINCREMENT ,
    Caption TEXT NOT NULL,
    Degrees INTEGER NOT NULL,
    Comments TEXT
);

-- Enskilda klädesplagg
CREATE TABLE IF NOT EXISTS Garment (
    GarmentId INTEGER PRIMARY KEY AUTOINCREMENT ,
    Caption TEXT NOT NULL,
    Purchased DATE NOT NULL,
    WashRecommendationID INTEGER NOT NULL,
    Color TEXT,
    Comments TEXT,
    FOREIGN KEY  (WashRecommendationID) REFERENCES WashRecommendation (WashRecommendationID)
);


-- Populerar WashRecommendation
INSERT INTO WashRecommendation (Caption, Degrees, Comments) VALUES ('Kulörtvätt', 60, 'Funkar för all 60-tvätt');
INSERT INTO WashRecommendation (Caption, Degrees, Comments) VALUES ('Mörk fintvätt', 40, 'Endast svarta kläder eller liknande färger');
INSERT INTO WashRecommendation (Caption, Degrees, Comments) VALUES ('Ljus fintvätt', 40, 'Endast ljusa kläder eller liknande färger');
INSERT INTO WashRecommendation (Caption, Degrees, Comments) VALUES ('Maskerad', 20, 'OBS! Endast handtvätt.');
INSERT INTO WashRecommendation (Caption, Degrees, Comments) VALUES ('Vittvätt', 60, 'Använd gärna tvättmedel för vittvätt');
INSERT INTO WashRecommendation (Caption, Degrees, Comments) VALUES ('Träningskläder', 30, 'Endast funktionsmaterial');


-- Populerar Garment
INSERT INTO Garment (Caption, Purchased, WashRecommendationID, Color, Comments) VALUES ('Långärmad finskjorta', datetime(), 3, 'Vit', 'Finaste skjortan med guldknappar');
INSERT INTO Garment (Caption, Purchased, WashRecommendationID, Color, Comments) VALUES ('Guldtröja', datetime(), 4, 'Guld', 'T-shirt av guld från Buttericks');
INSERT INTO Garment (Caption, Purchased, WashRecommendationID, Color, Comments) VALUES ('Svart byxa', datetime(), 2, 'Svart', 'Chino med 4 fickor');
INSERT INTO Garment (Caption, Purchased, WashRecommendationID, Color, Comments) VALUES ('Påslakan', datetime(), 1, 'Mörkgrått', '');
INSERT INTO Garment (Caption, Purchased, WashRecommendationID, Color, Comments) VALUES ('T-shirt', datetime(), 6, 'Blå', 'Midnattsloppet 2015');
INSERT INTO Garment (Caption, Purchased, WashRecommendationID, Color, Comments) VALUES ('Långärmad finskjorta', datetime(), 3, 'Vit', 'Blå knappar');


-- Tar fram vita kläder
SELECT GarmentId, Caption, Purchased, Color, Comments FROM Garment WHERE Color = 'Vit';

-- Tvättråd för fintvätt
SELECT WashRecommendationID, Caption, Degrees, Comments FROM WashRecommendation WHERE Degrees = 40;


-- Klädesplagg med tvättråd
SELECT Garment.GarmentId, Garment.Caption, Garment.Purchased, Garment.Color, Garment.Comments, WashRecommendation.Comments FROM Garment
INNER JOIN WashRecommendation on WashRecommendation.WashRecommendationID = Garment.WashRecommendationID;


-- Det gick hål i en ficka, så nu finns det bara 3 dugliga fickor kvar i byxan
UPDATE Garment SET Comments = 'Chino med 3 fickor' WHERE GarmentId = 3;


-- Skjortan utsliten, dags att åka till återvinningen
DELETE FROM Garment WHERE GarmentId = 6