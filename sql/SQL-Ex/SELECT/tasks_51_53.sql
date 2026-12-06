-- SQL-Ex: SELECT (обучающий этап)

-- Задача 51
WITH shi AS (
SELECT name, class FROM Ships
UNION
SELECT ship AS name, ship AS class FROM Outcomes
)
SELECT name
FROM shi
JOIN Classes c ON c.class = shi.class
WHERE c.numGuns = (
SELECT MAX(numGuns)
FROM shi
JOIN Classes ON Classes.class=shi.class
WHERE Classes.displacement = c.displacement
)

-- Задача 52
SELECT name 
FROM Ships
JOIN Classes ON Classes.class = Ships.class
WHERE (type='bb' OR type IS NULL) 
AND (country='Japan' OR country IS NULL) 
AND (numGuns>=9 OR numGuns IS NULL) 
AND (bore<19 OR bore IS NULL) 
AND (displacement<=65000 OR displacement IS NULL)

-- Задача 53
SELECT CAST(AVG(CAST(numGuns AS DECIMAL(10,2))) AS DECIMAL(10,2))
FROM Classes
WHERE type = 'bb'


