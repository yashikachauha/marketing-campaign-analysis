# marketing-campaign-analysis
SQL and Excel analysis of marketing campaign performance (practice project, simulated data)

# Marketing Campaign Performance Analysis

A practice project analysing digital marketing campaigns with SQL Server and Excel.

**Note:** the dataset is simulated, created for learning. It is not from a real company.

## Data
1,200 rows (Jan to Nov 2026), 6 channels, 24 campaigns, 4 product categories.

## Tools
SQL Server (GROUP BY, CTEs, subqueries, window functions), Excel (PivotTables, slicers, charts).

## What I did
- Cleaned the data (duplicates, channel names, blank regions)
- Calculated ROAS, CTR, CVR, CPC and CAC by channel, category, region and month
- Tested the effect of outliers (mean + 3 SD)
- Built an Excel dashboard comparing ROAS with targets

## Key findings
- Email has the highest ROAS (9.95); YouTube has the lowest (1.38).
- Region barely matters (ROAS gap of 0.19); channel and category matter far more.
- Outliers changed overall KPIs by only 2-3%, but October growth fell from 65% to 42%.

## Recommendation
Move part of the YouTube and weak Influencer budget to Email and Google Ads.
