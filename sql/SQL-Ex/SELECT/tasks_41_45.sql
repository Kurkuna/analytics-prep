-- SQL-Ex: SELECT (обучающий этап)

-- Задача 41
WITH d AS (
SELECT price, model
FROM  PC
UNION
SELECT price, model
FROM  Printer
UNION
SELECT price, model
FROM  Laptop
)
SELECT maker, 
CASE
WHEN 1<=(SELECT COUNT(*)
FROM d 
JOIN Product ON d.model = Product.model
WHERE d.price IS NULL 
AND maker = main.maker
)
THEN NULL
ELSE MAX(d.price)
END price
FROM Product main
JOIN d ON d.model = main.model
GROUP BY maker


-- Задача 42
SELECT ship, battle
FROM Outcomes
WHERE result = 'sunk'

-- Задача 43
SELECT DISTINCT name
FROM Battles
WHERE DATEPART(yy,date) NOT IN (
SELECT launched
FROM Ships
WHERE launched IS NOT NULL
)

-- Задача 44
SELECT name
FROM Ships
WHERE name LIKE 'R%'
UNION
SELECT ship
FROM Outcomes
WHERE ship LIKE 'R%'

-- Задача 45
SELECT name
FROM Ships
WHERE name LIKE '% % %'
UNION
SELECT ship
FROM Outcomes
WHERE ship LIKE '% % %'