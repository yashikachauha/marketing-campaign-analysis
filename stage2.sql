-- Channel-wise total spend, revenue aur conversions.
SELECT 
Channel3 AS Channel,
ROUND(SUM(Spend_INR), 2) AS total_spend,
ROUND(SUM(Revenue_INR), 2) AS total_revenue,
ROUND(SUM(Conversions), 2) AS total_conversion
FROM campaign
GROUP BY Channel3

--Channel-wise ROAS, highest se lowest
SELECT 
Channel3 AS channel,
ROUND(SUM(Revenue_INR) / SUM(Spend_INR), 2) AS ROAS
FROM campaign
GROUP BY Channel3
ORDER BY ROAS DESC

-- Channel-wise CTR, CVR, CPC aur CAC
SELECT
    Channel3 AS channel,
    ROUND(SUM(Clicks) * 100.0 / SUM(Impressions), 2) AS CTR,
    ROUND(SUM(Conversions) * 100.0 / SUM(Clicks), 2) AS CVR,
    ROUND(SUM(Spend_INR) / SUM(Clicks), 2) AS CPC,
    ROUND(SUM(Spend_INR) / SUM(Conversions), 2) AS CAC
FROM campaign
GROUP BY Channel3

--Product category-wise total revenue aur average spend.
SELECT 
Product_Category,
SUM(Revenue_INR) AS Total_revenue,
ROUND(AVG(Spend_INR), 2) AS Avg_Spend
FROM campaign
GROUP BY Product_Category

--Region-wise revenue. "Unknown" ko alag se kaise dikhaoge?
SELECT 
Region,
ROUND(SUM(Revenue_INR), 2) AS Revenue
FROM campaign
GROUP BY Region

--Channels where ROAS is greater than 3.
SELECT
Channel3 AS Channel,
SUM(Revenue_INR) / SUM(Spend_INR) AS ROAS
FROM campaign
GROUP BY Channel3
HAVING SUM(Revenue_INR) / SUM(Spend_INR) > 3
ORDER BY ROAS DESC

-- STAGE 2 INSIGHTS: CHANNEL PERFORMANCE
-- 1. Email is the best: ROAS 9.95, CAC 122, lowest CPC (4.99)
-- 2. YouTube is the weakest: ROAS 1.38, CAC 876 (about 7x Email)
-- 3. Google Ads has the best CVR (5.19%) and 2nd best ROAS (4.39)
-- 4. Influencer has the highest CPC (19.99) with a low ROAS (2.45)
-- 5. Spend is mismatched: Email got only about 4.4 lakh,
--    while Google Ads got 23 lakh and YouTube 12.7 lakh

--RECOMMENDATION
-- Move part of the YouTube budget to Email and Google Ads.
-- Increase Email spend gradually, as its reach may be limited.
