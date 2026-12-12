-- SQL-Ex: SELECT (обучающий этап)

-- Задача 58
WITH d AS (
SELECT maker,type,COUNT(model) AS c FROM Product
GROUP BY maker, type
),
b AS (
SELECT maker,COUNT(model) AS c FROM Product
GROUP BY maker
)
SELECT b.maker, t.type, CAST(
((ISNULL(d.c, 0) * 1.0/b.c)*100)
AS DECIMAL(10,2))
FROM b 
CROSS JOIN (SELECT DISTINCT type FROM Product) t
LEFT JOIN d ON d.maker=b.maker AND d.type = t.type

-- Задача 59
WITH a AS (
SELECT point, sum(inc) AS ost
FROM Income_o
GROUP BY point
),
b AS (
SELECT point, sum(out) AS ost
FROM Outcome_o
GROUP BY point
)
SELECT a.point, 
CASE
WHEN a.ost IS NULL
THEN -b.ost
WHEN b.ost IS NULL
THEN a.ost
ELSE a.ost-b.ost
END ost
FROM a
FULL JOIN b ON b.point = a.point


-- Задача 60
WITH a AS (
SELECT point, sum(inc) AS ost
FROM Income_o
WHERE date < '20010415'
GROUP BY point
),
b AS (
SELECT point, sum(out) AS ost
FROM Outcome_o
WHERE date < '20010415'
GROUP BY point
)
SELECT a.point, 
CASE

-- Задача 61
SELECT CASE
WHEN a.ost IS NULL
THEN -b.ost
WHEN b.ost IS NULL
THEN a.ost
ELSE a.ost-b.ost
END ost
FROM (
SELECT sum(inc) AS ost
FROM Income_o
) a, (
SELECT sum(out) AS ost
FROM Outcome_o
) b

-- Задача 62
SELECT CASE
WHEN a.ost IS NULL
THEN -b.ost
WHEN b.ost IS NULL
THEN a.ost
ELSE a.ost-b.ost
END ost
FROM (
SELECT sum(inc) AS ost
FROM Income_o
WHERE date<'20010415'
) a, (
SELECT sum(out) AS ost
FROM Outcome_o
WHERE date<'20010415'
) b

-- Задача 63
SELECT name
FROM Passenger p1
WHERE p1.ID_psg IN (
SELECT p3.ID_psg
FROM Passenger p3
JOIN Pass_in_trip p4 ON p3.ID_psg=p4.ID_psg
GROUP BY name,p3.ID_psg,place
HAVING COUNT(place)>1
)


-- Задача 64
WITH t1 AS (
SELECT Income.point, inc AS money, Income.date, 
CASE
WHEN Outcome.date IS NULL AND Income.date IS NULL
THEN NULL
WHEN Outcome.date IS NULL AND Income.date IS NOT NULL
THEN 'inc'
WHEN Outcome.date IS NOT NULL AND Income.date IS NULL
THEN 'out'
END flow
FROM Income
FULL JOIN Outcome ON Outcome.date = Income.date AND Outcome.point = Income.point
WHERE Income.point IS NOT NULL
UNION ALL
SELECT Outcome.point, out AS money, Outcome.date, 
CASE
WHEN Outcome.date IS NULL AND Income.date IS NULL
THEN NULL
WHEN Outcome.date IS NULL AND Income.date IS NOT NULL
THEN 'inc'
WHEN Outcome.date IS NOT NULL AND Income.date IS NULL
THEN 'out'
END flow
FROM Outcome
FULL JOIN Income ON Outcome.date = Income.date AND Outcome.point = Income.point
WHERE Outcome.point IS NOT NULL
)
 
SELECT DISTINCT point, date, t1.flow, SUM(money)
FROM t1
WHERE t1.flow IS NOT NULL
GROUP BY point, date, t1.flow

-- Задача 65
SELECT ROW_NUMBER() OVER (ORDER BY maker ASC, CASE type
WHEN 'PC' THEN 1
WHEN 'Laptop' THEN 2
WHEN 'Printer' THEN 3
END) AS num,
CASE WHEN (ROW_NUMBER() OVER (PARTITION BY maker ORDER BY 
CASE type
WHEN 'PC' THEN 1
WHEN 'Laptop' THEN 2
WHEN 'Printer' THEN 3
END)) = 1
THEN maker ELSE ''
END make, type
FROM Product
GROUP BY maker, type


-- Задача 66
WITH test AS (
SELECT date, COUNT(DISTINCT Pass_in_trip.trip_no) AS Qty
FROM Pass_in_trip
JOIN Trip ON Trip.trip_no = Pass_in_trip.trip_no
WHERE town_from = 'Rostov'
AND Pass_in_trip.date BETWEEN '20030401' AND '20030407'
GROUP BY date
),
dates AS (
SELECT CAST('20030401' AS DATETIME) AS date
UNION ALL
SELECT DATEADD(day, 1, date)
FROM dates
WHERE date < '20030407'
)
SELECT DISTINCT dates.date, 
CASE 
WHEN test.Qty IS NULL THEN 0
ELSE test.Qty
END t
FROM test
RIGHT JOIN dates ON test.date = dates.date