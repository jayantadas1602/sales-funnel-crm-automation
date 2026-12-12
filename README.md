# Project 2 — Sales Funnel Optimization & CRM Automation

**Portfolio simulation | Fictional B2B service company | Synthetic dataset (3,200 leads)**

## Disclosure
The user-provided brief suggested Maven Analytics and Kaggle as dataset sources. This self-contained package uses generated synthetic data and does not claim to download or reproduce either source. All records, agent labels, deal values and outcomes are illustrative.

## Files
- `report/Problem_Statement.pdf`, `report/Business_Assessment_Report.pdf`
- `report/CRM_Requirements.md`, `report/Lead_Prioritization_Framework.md`
- `process_maps/` — AS-IS/TO-BE PNG and editable Draw.io files
- `workbook/Analysis.xlsx` — funnel, source, agent, monthly, follow-up and KPI tabs
- `analysis/SQL_Queries.sql` — 10 SQL queries
- `automation/Automation_Workflow.json` — n8n conceptual blueprint
- `implementation/Implementation_Roadmap.pdf` and `.xlsx`
- `presentation/Executive_Presentation.pdf` and `.pptx`
- `data/` — sales leads and milestone activities
- `dashboard/` — static charts

## Synthetic headline metrics
Leads 3,200; qualified-or-later 1,563; meetings-or-later 1,195; proposals-or-later 778; won 109; overall win rate 3.4%; mean response 30.1 minutes; illustrative 15-minute SLA attainment 29.8%; won revenue ₹16,988,400.

## Reproduce
Load `data/sales_leads.csv` as `sales_leads` and run `analysis/SQL_Queries.sql` after adapting syntax to your database. Open `workbook/Analysis.xlsx` for precomputed summaries.

## Resume wording
“Built a simulated sales funnel optimization case study using 3,200 synthetic CRM leads; analysed channel, stage, response-time, follow-up and agent performance with SQL/Excel; designed CRM requirements, lead prioritisation, n8n automation and a 90-day roadmap.”

The n8n JSON is a node-level blueprint, not an import-ready export. Test with synthetic records only.
