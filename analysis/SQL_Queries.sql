-- Project 2: Sales Funnel Optimization & CRM Automation
-- Synthetic dataset only. Adapt date functions to your SQL engine.
-- 1. Lead source performance
SELECT lead_source, COUNT(*) leads, SUM(CASE WHEN conversion_status='Won' THEN 1 ELSE 0 END) won,
ROUND(100.0*SUM(CASE WHEN conversion_status='Won' THEN 1 ELSE 0 END)/COUNT(*),2) win_rate_pct
FROM sales_leads GROUP BY lead_source ORDER BY win_rate_pct DESC;
-- 2. Stage-wise conversion
SELECT COUNT(*) leads,
SUM(CASE WHEN lead_status IN ('Qualified','Meeting Booked','Proposal Sent','Negotiation','Won') THEN 1 ELSE 0 END) qualified,
SUM(CASE WHEN lead_status IN ('Meeting Booked','Proposal Sent','Negotiation','Won') THEN 1 ELSE 0 END) meetings,
SUM(CASE WHEN lead_status IN ('Proposal Sent','Negotiation','Won') THEN 1 ELSE 0 END) proposals,
SUM(CASE WHEN conversion_status='Won' THEN 1 ELSE 0 END) won FROM sales_leads;
-- 3. Response time and 15-minute SLA
SELECT ROUND(AVG(first_response_minutes),1) avg_response,
ROUND(100.0*AVG(CASE WHEN first_response_minutes<=15 THEN 1.0 ELSE 0.0 END),1) within_15m_pct FROM sales_leads;
-- 4. Agent performance
SELECT sales_agent,COUNT(*) leads,SUM(CASE WHEN conversion_status='Won' THEN 1 ELSE 0 END) wins,
ROUND(AVG(first_response_minutes),1) avg_response,ROUND(AVG(follow_up_count),2) avg_followups
FROM sales_leads GROUP BY sales_agent;
-- 5. Follow-up effectiveness
SELECT follow_up_count,COUNT(*) leads,
ROUND(100.0*SUM(CASE WHEN conversion_status='Won' THEN 1 ELSE 0 END)/COUNT(*),2) win_rate_pct
FROM sales_leads GROUP BY follow_up_count ORDER BY follow_up_count;
-- 6. Lost lead analysis
SELECT lead_source,lead_status,COUNT(*) lost_leads,ROUND(AVG(first_response_minutes),1) avg_response,
ROUND(AVG(follow_up_count),2) avg_followups FROM sales_leads WHERE conversion_status='Lost'
GROUP BY lead_source,lead_status ORDER BY lost_leads DESC;
-- 7. Revenue by channel
SELECT lead_source,SUM(CASE WHEN conversion_status='Won' THEN deal_value_inr ELSE 0 END) won_revenue_inr
FROM sales_leads GROUP BY lead_source ORDER BY won_revenue_inr DESC;
-- 8. Monthly conversion trends
SELECT SUBSTRING(lead_date,1,7) lead_month,COUNT(*) leads,
SUM(CASE WHEN conversion_status='Won' THEN 1 ELSE 0 END) wins
FROM sales_leads GROUP BY SUBSTRING(lead_date,1,7) ORDER BY lead_month;
-- 9. Response cohort conversion
SELECT CASE WHEN first_response_minutes<=15 THEN '0-15m' WHEN first_response_minutes<=60 THEN '16-60m'
WHEN first_response_minutes<=240 THEN '61-240m' ELSE '>4h' END response_band,COUNT(*) leads,
SUM(CASE WHEN conversion_status='Won' THEN 1 ELSE 0 END) wins FROM sales_leads
GROUP BY CASE WHEN first_response_minutes<=15 THEN '0-15m' WHEN first_response_minutes<=60 THEN '16-60m'
WHEN first_response_minutes<=240 THEN '61-240m' ELSE '>4h' END;
-- 10. Open pipeline
SELECT lead_status,COUNT(*) open_leads,ROUND(AVG(first_response_minutes),1) avg_response,
ROUND(AVG(follow_up_count),2) avg_followups FROM sales_leads WHERE conversion_status='Open' GROUP BY lead_status;
