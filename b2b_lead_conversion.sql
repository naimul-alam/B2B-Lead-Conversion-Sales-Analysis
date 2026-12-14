-- ============================================================================
-- Project: B2B Lead Conversion & Funnel Analysis
-- Database: PostgreSQL
-- Author: Naimul Alam
-- ============================================================================

-- 1. Deduplicated and Enriched Lead Master View
CREATE OR REPLACE VIEW vw_b2b_lead_funnel AS
WITH ranked_leads AS (
    SELECT
        l.lead_id,
        LOWER(TRIM(l.email)) AS clean_email,
        l.first_name,
        l.last_name,
        l.job_title,
        CASE
            WHEN l.job_title ILIKE ANY (ARRAY['%CEO%', '%Founder%', '%Owner%', '%Managing Director%']) THEN 'C-Level / Founder'
            WHEN l.job_title ILIKE ANY (ARRAY['%VP%', '%Vice President%', '%Director%', '%Head%']) THEN 'VP / Director'
            WHEN l.job_title ILIKE '%Manager%' THEN 'Manager'
            ELSE 'Other'
        END AS seniority_tier,
        c.company_name,
        c.industry,
        c.country,
        l.lead_source,
        l.verification_status,
        l.contacted_flag,
        l.replied_flag,
        l.meeting_booked_flag,
        l.converted_customer_flag,
        l.created_at,
        ROW_NUMBER() OVER (PARTITION BY LOWER(TRIM(l.email)) ORDER BY l.created_at DESC) AS rn
    FROM raw_b2b_leads l
    INNER JOIN target_companies c ON l.company_id = c.company_id
)
SELECT *
FROM ranked_leads
WHERE rn = 1
  AND verification_status = 'Valid';

-- 2. Conversion Rate by Decision-Maker Seniority Tier
SELECT
    seniority_tier,
    COUNT(lead_id) AS total_leads,
    SUM(contacted_flag) AS contacted_leads,
    SUM(replied_flag) AS total_replies,
    SUM(meeting_booked_flag) AS meetings_booked,
    ROUND(100.0 * SUM(replied_flag) / NULLIF(SUM(contacted_flag), 0), 2) AS reply_rate_pct,
    ROUND(100.0 * SUM(meeting_booked_flag) / NULLIF(SUM(contacted_flag), 0), 2) AS meeting_conversion_pct
FROM vw_b2b_lead_funnel
GROUP BY seniority_tier
ORDER BY meeting_conversion_pct DESC;

-- 3. Top Performing Industries by Lead-to-Customer Conversion
SELECT
    industry,
    country,
    COUNT(lead_id) AS verified_leads,
    SUM(meeting_booked_flag) AS meetings,
    SUM(converted_customer_flag) AS closed_customers,
    ROUND(100.0 * SUM(converted_customer_flag) / NULLIF(COUNT(lead_id), 0), 2) AS lead_to_customer_pct
FROM vw_b2b_lead_funnel
GROUP BY industry, country
HAVING COUNT(lead_id) >= 10
ORDER BY closed_customers DESC, meeting_conversion_pct DESC;
