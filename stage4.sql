-- Wo campaigns dikhao jinka ROAS overall average ROAS se zyada hai.
SELECT 
Campaign_Name AS Campaign,
SUM(Revenue_INR) / SUM(Spend_INR) AS ROAS
FROM campaign
GROUP BY Campaign_Name
HAVING SUM(Revenue_INR) / SUM(Spend_INR) > (
												SELECT 
												SUM(Revenue_INR) / SUM(Spend_INR) AS overall_roas
												FROM campaign
												)

-- Har channel ka best campaign (sabse zyada ROAS) nikalo.
WITH campaign_roas AS(
			SELECT 
			Campaign_Name,
			Channel3,
			SUM(Revenue_INR) / SUM(Spend_INR) AS roas
			FROM campaign
			GROUP BY Campaign_Name,Channel3
			),
channel_max AS (
   SELECT channel3,
   MAX(roas) AS max_roas
   FROM campaign_roas
   GROUP BY Channel3
   )
SELECT 
c.Channel3,
c.Campaign_Name,
c.roas
FROM campaign_roas c
JOIN channel_max m
on c.Channel3 = m.Channel3
AND c.roas = m.max_roas

--CTE banao jisme campaign-wise KPIs ho, phir usme se top 5 aur bottom 5 nikalo.
WITH KPIs AS (
		SELECT 
		Campaign_Name,
		ROUND(SUM(Revenue_INR) / SUM(Spend_INR), 2) AS ROAS,
		ROUND(SUM(Clicks) * 100.0 / SUM(Impressions), 2) AS CTR,
		ROUND(SUM(Conversions) * 100.0 / SUM(Clicks), 2) AS CVR,
		ROUND(SUM(Spend_INR) / SUM(Clicks), 2) AS CPC,
		ROUND(SUM(Spend_INR) / SUM(Conversions), 2) AS CAC
		FROM campaign
		GROUP BY Campaign_Name
		)
SELECT * FROM (SELECT TOP 5 * FROM KPIs ORDER BY ROAS DESC) AS top5
UNION ALL
SELECT * FROM (SELECT TOP 5 * FROM KPIs ORDER BY ROAS ASC)  AS bottom5

--Wo campaigns dikhao jahan spend zyada hai lekin ROAS 2 se kam hai. Ye budget waste ke candidates hain.
WITH campaign_totals AS (
    SELECT
        Campaign_Name,
        SUM(Spend_INR) AS total_spend,
        SUM(Revenue_INR) / SUM(Spend_INR) AS ROAS
    FROM campaign
    GROUP BY Campaign_Name
)
SELECT Campaign_Name, total_spend, ROAS
FROM campaign_totals
WHERE total_spend > (SELECT AVG(total_spend) FROM campaign_totals)
  AND ROAS < 2