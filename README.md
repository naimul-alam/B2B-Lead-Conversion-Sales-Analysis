# B2B Lead Conversion & Sales Funnel Analysis

## Project Overview
A data analytics project evaluating B2B lead generation quality, lead-to-meeting conversion rates, and customer acquisition performance across regions, company sizes, and lead sources.

- **Live Portfolio & Dashboard Visuals:** [View on Notion](https://naimul-alam.notion.site/Naimul-Alam-Data-Analytics-Portfolio-41cd70580cf380b49802ffe30b506e74)

## Tools & Skills Applied
- **PostgreSQL:** Relational data modeling, lead deduplication, funnel stage views, and cohort conversion queries.
- **Excel (Power Query & Pivot Tables):** Email domain validation checks, title categorization (C-Level, VP/Director, Manager), and data normalization.
- **Power BI:** Funnel charts, regional heatmaps, and dynamic DAX conversion metrics.

## Key DAX Measures Used
- `Total Verified Leads = DISTINCTCOUNT(Fact_Leads[Lead_ID])`
- `SQL Conversion Rate % = DIVIDE(CALCULATE(DISTINCTCOUNT(Fact_Leads[Lead_ID]), Fact_Leads[Is_Qualified] = 1), [Total Verified Leads], 0)`
- `Meeting Booked Rate % = DIVIDE(CALCULATE(DISTINCTCOUNT(Fact_Leads[Lead_ID]), Fact_Leads[Meeting_Booked] = 1), [Total Verified Leads], 0)`

## Key Business Insights
- **Decision-Maker Targeting:** Outreach directed at *Founders* and *Procurement/Operations Managers* achieved 2.3x higher meeting conversion than generic departmental inboxes.
- **Data Hygiene Impact:** Pre-outreach email verification reduced bounce rates below 2% and improved overall funnel efficiency.
