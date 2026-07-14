# Customer Purchase Analysis

**Turning 500K+ raw e-commerce transactions into a customer retention strategy — using Excel, MySQL & Power BI.**

![SQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Excel](https://img.shields.io/badge/Excel-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-01579B?style=for-the-badge)

---

## 📊 Dashboard Preview

<!-- Add your dashboard screenshots to a /screenshots folder and update the paths below.
     A recruiter will NOT open your .pbix — these images are what sells the project. -->

![Executive Summary]"E:\git project\customer-purchase-analysis\Power BI\Screenshot\Page_01 - Executive Summary.png"
![RFM Segments]"E:\git project\customer-purchase-analysis\Power BI\Screenshot\Page_02 - Customer Segments — RFM Analysis.png"
![Cohort Retention]"E:\git project\customer-purchase-analysis\Power BI\Screenshot\Page_03 - Cohort Retention Analysis.png"
![Customer Lifetime Value]"E:\git project\customer-purchase-analysis\Power BI\Screenshot\Page_04 - Customer Lifetime Value.png"
![Churn & At-Risk Analysis]"E:\git project\customer-purchase-analysis\Power BI\Screenshot\Page_05 - Churn & At-Risk Analysis.png"

---

## 🎯 The Business Problem

**Background.** *ShopKart*, a growing online retailer, has been investing heavily in customer acquisition — yet leadership has **no visibility into whether newly acquired customers ever return.** The Head of Growth suspects the business is stuck on a *"paid-acquisition treadmill"* — continuously paying to acquire one-time buyers instead of building a loyal, repeat-purchasing base. But no one can confirm it, because all customer behaviour is buried inside raw, order-level exports riddled with data quality issues: **~25% of rows carry null customer IDs**, cancellations and returns distort revenue, duplicates inflate counts, and non-product entries (postage, manual adjustments, bank charges) contaminate the data.

> *Are we building a loyal customer base, or paying to lose customers after a single purchase?*

**The problem.** As a result, critical questions stay unanswered:

- **Marketing** can't identify VIP customers, spot who's about to churn, or decide where to spend retention budget.
- **Finance** can't compute Customer Lifetime Value (CLV) or judge whether acquisition is actually profitable.
- **Product** doesn't know which items drive repeat purchases vs one-and-done buys.
- **The CEO** has no reliable measure of whether growth is healthy or artificially propped up by ad spend.

**This project** transforms the messy transaction data into a **customer-centric analytical model** that segments customers, tracks retention over time, quantifies lifetime value, and flags at-risk revenue — giving each team a clear, data-backed answer.

---

## 🗂️ Dataset

| | |
|---|---|
| **Source** | [UCI Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii) |
| **Volume** | ~500,000 transactions |
| **Customers** | ~5,000 unique customers |
| **Grain** | Order-line level (invoice → product → quantity → price) |
| **Period** | Real UK-based online retail transactions |

**Cleaning challenges handled:** cancelled orders (negative quantities), missing Customer IDs, duplicate invoice lines, and price/quantity outliers — all resolved in the Excel and MySQL layers before modeling.

---

## 🔧 Tech Stack & Pipeline

```
   Excel                MySQL                    Power BI
 ┌────────┐          ┌───────────┐           ┌─────────────┐
 │ Clean  │  ──────► │ Model +   │  ───────► │ 5-page      │
 │ raw    │          │ 20 queries│           │ dashboard   │
 │ data   │          │ vw_*_mart │           │ 13 measures │
 └────────┘          └───────────┘           └─────────────┘
  dedup,              RFM (NTILE),             DAX, slicers,
  null fix,           cohort (PERIOD_DIFF),    drilldowns
  outliers            CLV / churn logic
```

1. **Excel** — initial cleaning: removed cancellations, handled nulls, standardized fields.
2. **MySQL** — built the analytical layer: **20 queries** and a master view (`vw_customer_mart`) covering RFM scoring, cohort retention, CLV, and churn signals using window functions (`NTILE`, `LAG`, `ROW_NUMBER`), CTEs, and `PERIOD_DIFF`.
3. **Power BI** — 5-page interactive dashboard driven by **13 DAX measures** with slicers and drill-downs for self-service exploration.

---

## 📈 Key Insights

> The numbers below are the actual findings from the analysis — the part recruiters and interviewers care about most.

- **33% of customers never make a second purchase.** One-third of acquisition spend produces no repeat revenue.
- **Retention cliff at day 60.** Customer drop-off sharply accelerates around the 60-day mark — the critical window for re-engagement.
- **Revenue is highly concentrated** across a small set of high-value (VIP / Loyal) customers, making retention far cheaper than acquisition.
- **Cohort anomaly:** Month-1 retention (20.99%) reads *lower* than Month-3 (21.72%) because each average is drawn from different cohort populations and reflects dataset seasonality — a nuance that matters when reporting retention honestly.

---

## 💡 Recommendation

A **30-day second-purchase email automation** targeting first-time buyers before the day-60 cliff — projected to **recover 8–12% of revenue with no additional acquisition spend.**

---

## 🖥️ Dashboard Pages

| # | Page | What it answers |
|---|------|-----------------|
| 1 | **Executive Summary** | Top-line KPIs: revenue, customers, AOV, repeat rate |
| 2 | **RFM Segments** | 6 segments — VIP, Loyal, New, At-Risk, Hibernating, Lost |
| 3 | **Cohort Retention Analysis** | Monthly retention heatmap + retention curves |
| 4 | **Customer Lifetime Value** | CLV distribution and value concentration |
| 5 | **Churn & At-Risk Analysis** | High-CLV customers flagged for retention outreach |

**Sample DAX measures:** CLV, Churn Rate, Repeat Purchase Rate, YoY Growth (13 total).

```

## 🚀 How to Explore

1. Browse the SQL in `/sql` — start with `02_analysis.sql` to see the final model.
2. Open the screenshots in `/dashboard/screenshots` for the visual walkthrough.
3. Open the `.pbix` in Power BI Desktop (update the data source path if reconnecting).

---

*Built as an end-to-end demonstration of the full analyst workflow: raw data → cleaning → SQL modeling → dashboard → business recommendation.*
