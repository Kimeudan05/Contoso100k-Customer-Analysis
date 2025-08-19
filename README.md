# Contoso Cohort & Churn Analysis

![SQL](https://img.shields.io/badge/SQL-PostgreSQL-blue?style=for-the-badge&logo=postgresql&logoColor=white)
![Python](https://img.shields.io/badge/Python-Pandas-yellow?style=for-the-badge&logo=python&logoColor=white)

## Project Overview

This project analyzes the **Contoso-100K** dataset to explore customer behavior, revenue trends, and churn across cohorts. It helps answer core business questions, draw actionable insights, and inform retention strategies.

---

## Key Questions Investigated

| Question                                                                                                                    | Description                                                                   |
| --------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------- |
| ![](https://img.shields.io/badge/1-%F0%9F%9A%80-yellow) **What are the cohort-year revenue trends?**                        | We measure total and average revenue per customer for each cohort.            |
| ![](https://img.shields.io/badge/2-%F0%9F%93%9A-yellow) **How have monthly customer counts and revenue evolved over time?** | We analyze month-over-month patterns in customer activity and revenue.        |
| ![](https://img.shields.io/badge/3-%F0%9F%94%8B-yellow) **What proportion of customers has churned vs. remained active?**   | Customers who haven’t purchased in the last 6 months are flagged as churned.  |
| ![](https://img.shields.io/badge/4-%F0%9F%8C%90-yellow) **How does churn rate vary by cohort?**                             | We compare active vs churned percentages across cohort years.                 |
| ![](https://img.shields.io/badge/5-%F0%9F%92%AF-yellow) **What is the overall retention status?**                           | Aggregated customer status provides high-level insight into retention health. |

---

## Visual Insights

_(Linked `.sql` queries and charts)_

- **Cohort Revenue Trends**: Total and per-customer revenue increase until 2018–2019, dip sharply in 2020 (pandemic impact), with uneven recovery through 2023 and a decline in 2024.  
  [View Query](./Queries/cohort_year_analysis.sql)

- **Monthly Customer Counts**: Customer acquisition surged up to 2019, dropped heavily during 2020, rebounded in later years, with volatility in 2024.  
  [View Query](./Queries/customer_analysis.sql)

![Customer Trends](/images/customers_trend.png)

- **Churn & Active Status**: ~90% churn across cohorts; only ~10% of customers remain active. Active customers: 4,441 vs. churned: 42,472.  
  [View Query](./Queries/customer_retention.sql)

![Churned Pie Chart](/images/churned.png)

- **Cohort Churn Trends**: Persistent high churn; negligible improvement over time.  
  [View Query](./Queries/churned_percentages.sql)

---

## 📈 Key Visuals Summary

1. **📉 Total Revenue by Cohort Year**  
   Revenue peaked in 2018–2019, declined sharply around 2020, recovered in 2022, then declined again.

2. **👥 Monthly Customer Growth**  
   Steady growth until 2020, followed by volatility post-pandemic.

3. **📉 Churn Overview**  
   Out of 46,913 customers, 42,472 (90.5%) have churned. Only 4,441 (9.5%) remain active.

4. **📆 Churn Percentage by Cohort**  
   Older cohorts (2015–2018) show high churn (~91%). Newer cohorts (2022–2023) show slight improvements (~10% active).

---

## Context & Interpretation

- **Pandemic Disruption**: The decline in 2020 aligns with global retail slowdowns — Kenya's retail sector dropped ~41%, hospitality by ~50%.  
  ![Revenue Trends](/images/revenue_trend.png)

- **Retention Challenge**: Despite customer acquisition, most churn within months. Long-term engagement remains low.

---

## 📊 Insights & Observations

### 🧠 Business Insights

- 📉 Revenue and active customers dropped significantly in 2020 due to pandemic effects.
- ⚠️ Churn rate is extremely high (~90%) across most cohorts.
- 🧲 Customer acquisition efforts appear to have declined after 2021.
- 🎯 Slight improvements in retention among recent cohorts suggest better onboarding or campaigns.

---

## Actionable Recommendations

1. **Launch Early Engagement Campaigns**  
   Target customers within their first 6 months to increase retention.

2. **Run Win‑Back Initiatives**  
   Re-engage churned users with tailored offers or messages.

3. **Drill into Cohort Patterns**  
   Investigate top-performing cohorts (2016–2018) to replicate successful strategies.

4. **Segment Customer Behavior**  
   Use dimensions like acquisition source, geography, or category to personalize retention strategies.

5. **Track Post‑Pandemic Recovery**  
   Monitor trends to adapt marketing strategies and promotional cycles.

---

## 📌 Conclusion

This analysis highlights critical retention and revenue challenges in the Contoso dataset. With only ~9.5% of customers remaining active, the focus must shift to long-term engagement strategies.

By applying targeted retention tactics, businesses can reduce churn and maximize customer lifetime value.

---

## Tools & Technologies

- **SQL (PostgreSQL)** – Data querying, cohort analysis, churn logic
- **Python (Pandas)** – Data transformation and visualization
- **Excel** – Trend visualization and reporting
- **GitHub** – Code repository and project sharing
- **ChatGPT** – Used for visualization planning and content generation

---

## How to Reproduce

1. Clone this repo.
2. Load the Contoso‑100K dataset using the `contoso_100k.sql` file in the `data_source` folder.
3. Run the SQL scripts (`cohort_analysis.sql`, `churn_analysis.sql`, etc.) in PostgreSQL.
4. Use Excel or Python for chart creation (refer to `/images` for examples).
5. Follow this README to interpret outputs and guide next steps.

---

## Future Enhancements

- Add retention curves and LTV tracking dashboards.
- Include demographic-based segmentation (e.g., gender, region).
- Develop churn prediction models using machine learning.

---

## 👤 Author

Produced by **Daniel Kimeu**  
🔗 [GitHub Profile](https://github.com/kimeudan05)
