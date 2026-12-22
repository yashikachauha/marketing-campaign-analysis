-- Q1: Total rows, unique campaigns, channels aur regions
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Campaign_Name) AS unique_campaign,
    COUNT(DISTINCT Channel3) AS unique_channel,
    COUNT(DISTINCT Region) AS unique_region
FROM campaign;


-- Q2: Sabse zyada revenue wali top 10 rows
SELECT TOP 10 *
FROM campaign
ORDER BY Revenue_INR DESC;


-- Q3: Instagram campaigns jinka spend 5000 se zyada hai
SELECT *
FROM campaign
WHERE Channel3 = 'Instagram'
  AND Spend_INR > 5000;


-- Q4: Region "Unknown" wali rows ki count
SELECT
    COUNT(*) AS unknown_rows
FROM campaign
WHERE Region = 'Unknown';


-- Q5: Skincare ya Makeup, jinke conversions 20 se zyada hain
SELECT *
FROM campaign
WHERE Product_Category IN ('Skincare', 'Makeup')
  AND Conversions > 20;