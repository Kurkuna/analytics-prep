-- SQL-Ex: SELECT (обучающий этап)

-- Задача 39
SELECT DISTINCT ship
FROM Outcomes a
JOIN Battles b ON b.name = a.battle
WHERE result = 'damaged'
AND EXISTS (
SELECT ship
FROM Outcomes a2
JOIN Battles b2 ON b2.name = a2.battle
WHERE b2.date > b.date AND a.ship=a2.ship
)


-- Задача 40
SELECT maker, type
FROM Product a
GROUP BY maker, type
HAVING COUNT(model)>1
AND 1 = (SELECT COUNT(DISTINCT type)
FROM Product
WHERE maker = a.maker
)
