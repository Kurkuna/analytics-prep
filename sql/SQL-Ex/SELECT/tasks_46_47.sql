-- SQL-Ex: SELECT (обучающий этап)

-- Задача 46
SELECT ship, displacement, numGuns
FROM Outcomes
JOIN Classes ON Outcomes.ship = Classes.class
WHERE battle = 'Guadalcanal' AND NOT EXISTS(SELECT 1 FROM Ships WHERE Outcomes.ship = name)
UNION ALL
SELECT ship, displacement, numGuns
FROM Outcomes
JOIN Ships ON Outcomes.ship = Ships.name
JOIN Classes ON Ships.class = Classes.class
WHERE battle = 'Guadalcanal'
UNION
SELECT ship, NULL, NULL
FROM Outcomes
WHERE battle = 'Guadalcanal' 
AND NOT EXISTS(SELECT 1 FROM Ships WHERE Outcomes.ship = name) 
AND NOT EXISTS(SELECT 1 FROM Classes WHERE Outcomes.ship = class)

-- Задача 47
WITH al AS (
SELECT ship, country
FROM Outcomes
JOIN Classes ON Classes.class = Outcomes.ship
UNION
SELECT name, country
FROM Ships
JOIN Classes ON Classes.class = Ships.class
)
SELECT country
FROM al
LEFT JOIN Outcomes ON Outcomes.ship = al.ship AND result = 'sunk'
GROUP BY country
HAVING COUNT(Outcomes.ship) = COUNT(al.ship)



