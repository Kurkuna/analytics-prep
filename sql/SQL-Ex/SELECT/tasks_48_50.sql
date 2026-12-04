-- SQL-Ex: SELECT (обучающий этап)

-- Задача 48
WITH s AS (
SELECT name, Ships.class AS class
FROM Ships
JOIN Outcomes ON Ships.name = Outcomes.ship
WHERE result = 'sunk'
UNION
SELECT ship, ship AS class
FROM Outcomes
WHERE result = 'sunk'
)
SELECT DISTINCT Classes.class 
FROM Classes
JOIN s ON s.class = Classes.class

-- Задача 49
SELECT name 
FROM Ships
JOIN Classes ON Classes.class = Ships.class
WHERE bore = 16
UNION
SELECT ship 
FROM Outcomes
JOIN Classes ON Classes.class = Outcomes.ship
WHERE bore = 16

-- Задача 50
SELECT DISTINCT Battles.name
FROM Battles
JOIN Outcomes ON Battles.name = Outcomes.battle
JOIN Ships ON Ships.name = Outcomes.ship
JOIN Classes ON Classes.class = Ships.class
WHERE Classes.class = 'Kongo'


