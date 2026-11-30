-- SQL-Ex: SELECT (обучающий этап)

-- Задача 31
SELECT DISTINCT class, country
FROM Classes
WHERE bore>=16


-- Задача 32
SELECT country, CAST(AVG(bore * bore * bore / 2.0) AS DECIMAL(10,2)) AS weight
FROM (
SELECT country, bore, name
FROM Classes
JOIN Ships ON Ships.class = Classes.class
UNION
SELECT country, bore, ship
FROM Classes
JOIN Outcomes ON Outcomes.ship = Classes.class
WHERE ship NOT IN (SELECT name FROM Ships)
) y
GROUP BY country

-- Задача 33
SELECT 
SELECT ship FROM Outcomes
WHERE battle = 'North Atlantic' AND result = 'sunk'


-- Задача 34 
SELECT DISTINCT name
FROM (
SELECT name AS name
FROM Ships
JOIN Classes ON Classes.class = Ships.class
WHERE displacement > 35000 AND launched >=1922 AND type = 'bb'
) y
GROUP BY point, date

-- Задача 35 
SELECT DISTINCT model, type
FROM Product
WHERE model NOT LIKE '%[^0-9]%' OR model NOT LIKE '%[^A-Za-z]%'

-- Задача 36 
SELECT DISTINCT name
FROM 
(
SELECT name AS name
FROM Ships
JOIN Classes ON Classes.class = Ships.name
UNION
SELECT ship AS name
FROM Outcomes
JOIN Classes ON Classes.class = Outcomes.ship
) Y

-- Задача 37 
SELECT class
FROM 
(
SELECT class, name FROM Ships
UNION
SELECT ship AS class, ship AS name FROM Outcomes
JOIN Classes ON Classes.class = Outcomes.ship
UNION
SELECT class, name FROM Outcomes
JOIN Ships ON Ships.name = Outcomes.ship
) Y
GROUP BY class
HAVING COUNT(*)=1

-- Задача 38
SELECT country
FROM Classes 
WHERE type = 'bb'
INTERSECT
SELECT country
FROM Classes 
WHERE type = 'bc' 