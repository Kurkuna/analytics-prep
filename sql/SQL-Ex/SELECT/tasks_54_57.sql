-- SQL-Ex: SELECT (обучающий этап)

-- Задача 54
WITH shi AS (
SELECT name, class FROM Ships
UNION
SELECT ship, ship FROM Outcomes
)
SELECT CAST(AVG(CAST( numGuns AS DECIMAL(10,2))) AS DECIMAL(10,2)) AS a
FROM shi
JOIN Classes c ON c.class = shi.class
WHERE type = 'bb'

-- Задача 55
SELECT Classes.class, MIN(launched)
FROM Ships
RIGHT JOIN Classes ON Classes.class = Ships.class
GROUP BY Classes.class

-- Задача 56
WITH res AS (
SELECT name, Classes.class AS class
FROM Classes
JOIN Ships ON Classes.class = Ships.class
JOIN Outcomes ON Outcomes.ship = Ships.name
WHERE result = 'sunk'
UNION
SELECT ship, class
FROM Classes
JOIN Outcomes ON Classes.class = Outcomes.ship
WHERE result = 'sunk'
)
SELECT class, COUNT(class) AS count
FROM res
GROUP BY class
UNION 
SELECT Classes.class, 0 AS count
FROM Classes
WHERE Classes.class NOT IN (SELECT class FROM res)
GROUP BY Classes.class

-- Задача 57
WITH res AS (
SELECT Classes.class, name
FROM Classes
JOIN Ships ON Classes.class = Ships.class
JOIN Outcomes ON Ships.name = Outcomes.ship
WHERE result = 'sunk'
UNION
SELECT class, ship
FROM Classes
JOIN Outcomes ON Classes.class = Outcomes.ship
WHERE result = 'sunk'
),
res2 AS (
SELECT Classes.class, name
FROM Classes
JOIN Ships ON Classes.class = Ships.class
UNION
SELECT class, ship
FROM Classes
JOIN Outcomes ON Classes.class = Outcomes.ship
),
res3 AS (
SELECT class, COUNT(name) AS count
FROM res2
GROUP BY class
HAVING COUNT(name)>=3
)
SELECT class, COUNT(name) AS s
FROM res
WHERE class IN (SELECT class FROM res3)
GROUP BY class

