-- Har row ko ROAS ke hisaab se "High" (4+), "Medium" (2-4) ya "Low" (2 se kam) label do
WITH labelled AS (
SELECT
CASE WHEN Revenue_INR / Spend_INR > 4 THEN 'High'
	WHEN Revenue_INR / Spend_INR >= 2 THEN 'Medium'
	ELSE 'Low'
	END AS ROAS_Category
FROM campaign
)
SELECT
  ROAS_Category,
  COUNT(*) AS total_rows
FROM labelled
GROUP BY ROAS_Category
ORDER BY total_rows DESC

--Date column se month nikalo.
SELECT
    [Date],
    TRY_CONVERT(date, [Date]) AS converted_date,
    MONTH(TRY_CONVERT(date, [Date])) AS month_num
FROM campaign

--Month-wise total revenue aur spend.
SELECT 
MONTH(TRY_CONVERT(date, [Date])) AS Month_Num,
ROUND(SUM(Revenue_INR), 2) AS Revenue,
ROUND(SUM(Spend_INR), 2) AS Spend
FROM campaign
GROUP BY MONTH(TRY_CONVERT(date, [Date]))
ORDER BY Revenue asc

--Kaun sa month sabse achha raha aur kaun sa sabse kamzor?
/*
October is the best month: highest revenue and highest ROAS (4.10).
July is the weakest: lowest revenue and lowest ROAS (3.23).
*/

--"Unknown" region ko "Not Available" se replace karke result dikhao.
SELECT *
FROM (
    SELECT REPLACE(Region, 'Unknown', 'Not Available') AS Region
    FROM campaign
) AS t
WHERE Region = 'Not Available'

