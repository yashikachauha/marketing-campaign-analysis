--Har channel ke andar campaigns ko revenue ke hisaab se rank karo.
WITH campaign_revenue AS (
         SELECT 
		 Channel3,
		 Campaign_Name,
		 SUM(Revenue_INR) AS rev
		 FROM campaign
		 GROUP BY Channel3,Campaign_Name
)
SELECT 
channel3,
Campaign_Name,
rev AS revenue,
RANK() OVER(PARTITION BY Channel3 ORDER BY rev DESC) AS Rnk
FROM campaign_revenue
ORDER BY Channel3,Rnk

--Month-wise running total of revenue.
WITH month_rev AS (
          SELECT 
		  MONTH(TRY_CONVERT(date, [Date])) AS month_num,
		  SUM(Revenue_INR) AS rev
		  FROM campaign
		  GROUP BY MONTH(TRY_CONVERT(date, [Date]))
		  )

SELECT 
month_num,
rev,
SUM(rev) OVER(ORDER BY month_num) AS running_total
FROM month_rev
ORDER BY month_num

--month-on-month revenue growth %
WITH month_growth AS (
        SELECT 
		MONTH(TRY_CONVERT(date, [Date])) as month_num,
		SUM(Revenue_INR) AS rev
		FROM campaign
		WHERE Clicks <= 1232.72
		GROUP BY MONTH(TRY_CONVERT(date, [Date]))
)

SELECT 
month_num,
rev,
LAG(rev) OVER(ORDER BY month_num) AS prev_rev,
ROUND((rev-LAG(rev) OVER(ORDER BY month_num)) * 100.0 /LAG(rev) OVER(ORDER BY month_num), 2) AS growth_pct
FROM month_growth
ORDER BY month_num
/*
 1. Revenue is volatile and swings up and down almost every month.
2. October had the biggest jump (+65.17%), then fell 22.88% in November.
3. Other big moves: August +34.06%, September -23.38%, April -21.52%.
NOTE: October's spike may come from a few outlier rows.
*/

--har product category ke andar revenue ka share.
WITH category_rev AS (
         SELECT
		 Product_Category,
		 Campaign_Name,
		 SUM(Revenue_INR) AS rev
		 FROM campaign
		 GROUP BY Product_Category,Campaign_Name
)
SELECT 
Product_Category,
Campaign_Name,
ROUND(rev*100.0/SUM(rev) OVER(PARTITION BY Product_Category), 2) AS category_share
FROM category_rev
ORDER BY Product_Category, category_share DESC
-- 1. Google Ads brings the biggest share in every category (about 34% to 41%).
-- 2. YouTube brings the smallest share in every category (about 6% to 7%).
-- 3. Email's share is moderate (about 14% to 17%), but it needs very little spend,
--    so its ROAS is the highest.
-- 4. Share shows revenue only, not efficiency, so it should be read along with ROAS.