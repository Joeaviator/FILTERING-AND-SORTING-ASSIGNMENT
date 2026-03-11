DROP TABLE IF EXISTS Airplanes;
CREATE TABLE Airplanes (
Model VARCHAR(255) PRIMARY KEY,
Ranges VARCHAR(255),
Capacity VARCHAR(255),
Manufacturer VARCHAR(255),
YearOfManufacture INT
);
INSERT INTO Airplanes (Model, Ranges, Capacity, Manufacturer, YearOfManufacture) VALUES
('Boeing 787', '7,635 nautical miles', '242-335 passengers', 'Boeing', 2011),
('Airbus A350', '8,000 nautical miles', '300-350 passengers', 'Airbus', 2013),
('Boeing 777', '7,370 nautical miles', '314-396 passengers', 'Boeing', 1995),
('Airbus A380', '8,000 nautical miles', '555-850 passengers', 'Airbus', 2005),
('Boeing 747', '7,790 nautical miles', '366-524 passengers', 'Boeing', 1969),
('Airbus A320', '3,300 nautical miles', '140-240 passengers', 'Airbus', 1988),
('Boeing 737', '3,850 nautical miles', '85-215 passengers', 'Boeing', 1967),
('Airbus A330', '6,350 nautical miles', '250-300 passengers', 'Airbus', 1992),
('Boeing 767', '6,385 nautical miles', '181-375 passengers', 'Boeing', 1982),
('Airbus A310', '5,150 nautical miles', '280-280 passengers', 'Airbus', 1983);
SELECT * FROM Airplanes;
-- Counting the average ranges of all airplanes using Casting
SELECT 
    AVG(CAST(REPLACE(REPLACE(Ranges, ',', ''), ' nautical miles', '') AS DECIMAL)) AS "Average Range"
FROM Airplanes;
--Oldest to Newest Planes
SELECT YearOfManufacture, 
       COUNT(*) AS "Number of Planes"
FROM Airplanes
GROUP BY YearOfManufacture
ORDER BY YearOfManufacture ASC; 
