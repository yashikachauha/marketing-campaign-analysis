---Outlier rows (bahut zyada clicks) ko alag karo. Unhe hatane se result kitna badalta hai?
WITH outlier AS (
       SELECT 
	   date,
	   Campaign_Name,
	   Clicks,
	   round(AVG(Clicks) OVER() + 3 * STDEV(Clicks) OVER(), 2) AS ThreshHold
	   FROM campaign
)

SELECT *
FROM outlier
WHERE Clicks > ThreshHold
ORDER BY Clicks DESC;

SELECT
    COUNT(*) AS total_rows,
    ROUND(SUM(Revenue_INR) / SUM(Spend_INR), 3)       AS ROAS,
    ROUND(SUM(Clicks) * 100.0 / SUM(Impressions), 3)  AS CTR,
    ROUND(SUM(Conversions) * 100.0 / SUM(Clicks), 3)  AS CVR
FROM campaign;

SELECT
    COUNT(*) AS total_rows,
    ROUND(SUM(Revenue_INR) / SUM(Spend_INR), 3)       AS ROAS,
    ROUND(SUM(Clicks) * 100.0 / SUM(Impressions), 3)  AS CTR,
    ROUND(SUM(Conversions) * 100.0 / SUM(Clicks), 3)  AS CVR
FROM campaign
WHERE Clicks <= 1232.72;
-- 1. Overall KPIs barely change (about 2-3%), so overall results are reliable.
-- 2. October growth falls from 65.17% to 41.98% without outliers,
--    so about 23 points came from a few extreme rows. October is still the best month.
-- 3. October growth is uneven: North and East grew most, South and West barely.
--    A festive season effect is possible, but spend also rose about 25%,
--    and November fell 27%, so this is a hypothesis, not proof.

--channel aur product category ke combination mein kaun sa best hai
SELECT 
Channel3,
Product_Category,
ROUND(SUM(Revenue_INR)/SUM(Spend_INR), 2) AS ROAS
FROM campaign
GROUP BY Channel3, Product_Category
ORDER BY ROAS DESC
-- 1. Email is best in every category (ROAS 6.79 to 14.85).
-- 2. Weakest pairs are YouTube and Influencer. YouTube + Haircare (0.91) earns less than it spends.
-- 3. Influencer + Fragrance (3.75) is strong, so do not cut Influencer entirely.
-- 4. Fragrance is the best category across most channels.
-- RECOMMENDATION: Move budget from YouTube and weak Influencer pairs to Email
--    and Google Ads (Fragrance, Skincare). Raise Email gradually.

--region-wise ROAS
SELECT 
Region,
ROUND(SUM(Revenue_INR)/SUM(Spend_INR), 2) AS ROAS
FROM campaign
WHERE Region != 'Unknown'
GROUP BY Region
ORDER BY ROAS DESC
-- 1. East is best (3.66) and South is weakest (3.47), but the gap is only 0.19.
-- 2. All regions are close to the overall ROAS (3.53), so region is not a strong lever.
-- 3. Channel and category matter far more than region 

--RECOMMENDATION: BUDGET SHIFT OF 1 LAKH
-- 1. Region is not a lever (ROAS gap only 0.19), so no shift by region.
-- 2. Take budget from the weakest pairs: YouTube (ROAS 0.91 to 1.36)
--    and Influencer Haircare/Makeup (1.64 and 2.07).
-- 3. Move it to Email, Google Ads and Instagram, focusing on Fragrance and Skincare.
--    Raise Email gradually, as its reach may be limited.
-- 4. Keep Influencer + Fragrance (ROAS 3.75), it is still strong.
-- 5. Instagram is chosen as Gen Z likes skin and beauty content (an assumption,
--    age data is not in the dataset). Its ROAS is only average (3.50), so it gets the smallest share.
-- 6. Track ROAS for 2 to 3 weeks before moving more budget.