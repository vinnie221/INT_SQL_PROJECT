# SQL - Sales Analysis

## Overview
This analysis examines customer segments, cohorts, and retention patterns to understand revenue contributions, identify churn risks, and highlight opportunities for maximizing long-term customer value.  


## Business Questions
1. **Customer Segmentation:** How do different customer segments (based on Lifetime Value) contribute to total revenue, and what strategies can be applied to maximize value from each segment?
2. **Cohort Analysis:** How do different customer groups 
    generate revenue?
3. **Retention Analysis:** Which customers haven't purchased recently? 

## Analysis Approach
## 1. Customer Segmentation Analysis

- Categorized customers based on total lifetime value (LTV)  
- Assigned customers to **High**, **Mid**, and **Low-value** segments  
- Calculated key metrics: **total revenue**

Query: [2_cohort_analysis](/1_customer_segmentation.sql)


### Visualization
<img src="Images/1_customer_segmentation.png" width="50%">

### Key Findings
- **High-value segment (25% of customers)** drives **66% of revenue ($135.4M)**  
- **Mid-value segment (50% of customers)** generates **32% of revenue ($66.6M)**  
- **Low-value segment (25% of customers)** accounts for **2% of revenue ($4.3M)**  

### Business Insights
- **High-Value (66% revenue):** Offer premium membership program to 12,372 VIP customers, as losing one customer significantly impacts revenue  
- **Mid-Value (32% revenue):** Create upgrade paths through personalized promotions, with potential **$66.6M – $135.4M** revenue opportunity  
- **Low-Value (2% revenue):** Design re-engagement campaigns and price-sensitive promotions to increase purchase frequency  

### Strategic Recommendations:

1. **VIP Customer Retention (High-Value Segment – 66% Revenue)**  
   - Launch a premium membership program with exclusive perks.  
   - Provide priority support and early access to products to reduce churn.  

2. **Upsell Opportunities (Mid-Value Segment – 32% Revenue)**  
   - Implement personalized upgrade campaigns to move mid-value customers into higher tiers.  
   - Offer bundle discounts or loyalty-based rewards to unlock the projected $66.6M – $135.4M opportunity.  

3. **Re-Engagement of Low-Value Customers (2% Revenue)**  
   - Run price-sensitive promotions and targeted discounts.  
   - Use gamification or referral incentives to increase purchase frequency.  

4. **Segment-Specific Marketing Strategy**  
   - Align marketing campaigns with customer value tiers.  
   - Dedicate premium retention resources to high-value customers, while automating campaigns for mid- and low-value groups.  



## 2. Cohort Analysis
- Tracked revenue and customer count per Cohort
- Cohorts were grouped by year of first purchase
- Analyzed customer retention at cohort level

Query: [2_cohort_analysis](/2_cohort_analysis.sql)

**Visualization:**
![Cohort Analysis](/Images/CohortGraph.png)

**Key Findings:**
- Revenue per customer shows an alarming decreasing trend
    - 2022 - 2024 are consistentle performing worse than earlier cohorts

**Business Insights**
- value extracted from customers is decreasing over time
    and needs further investigation
- in 2023 - 2024 we saw a decrease in number of customers acquired, which is concerning
- And because of that, the company is facing a potential revenue decline



### Strategic Recommendations:

1. **Investigate Declining Revenue per Customer**  
   - Conduct root-cause analysis to identify whether the decline is due to pricing, product quality, or reduced customer engagement.  
   - Run customer surveys and cohort comparisons to uncover hidden issues.  

2. **Strengthen Customer Value Extraction**  
   - Introduce cross-sell and upsell strategies to increase average revenue per user (ARPU).  
   - Implement loyalty programs that reward higher spending and repeat purchases.  

3. **Boost Customer Acquisition (2023–2024 Decline)**  
   - Reassess marketing channels to identify underperforming ones.  
   - Invest in targeted digital campaigns and referral programs to rebuild acquisition momentum.  

4. **Revenue Protection & Growth Strategy**  
   - Diversify revenue streams to reduce dependency on single cohorts.  
   - Forecast future revenue under different acquisition and retention scenarios to guide decision-making.  




### 3. Customer Retention

**Query:** [3_retention_analysis](/3_retention_analysis.sql)

- Identified customers at risk of churning  
- Analyzed last purchase patterns  
- Calculated customer-specific metrics  

**Visualization:**


<img src = "Images/3_customer_churn_cohort_year.png" alt ="Customer Churn by Cohort Year" width = "65%">

**Key Findings:**
- Cohort churn stabilizes at ~90% after 2–3 years, indicating a predictable long-term retention pattern.  
- Retention rates are consistently low (8–10%) across all cohorts, suggesting retention issues are systemic rather than specific to certain years.  
- Newer cohorts (2022–2023) show similar churn trajectories, signaling that without intervention, future cohorts will follow the same pattern.  

**Business Insights:**

- Strengthen engagement strategies to target the first 1-2 years with onboarding incentives, loyalty rewards, and personalized offers to improve long-term retention.
- Re-engage high-value churned customers by focusing on targeted win-back campaigns rather than broad retention efforts, as reactivating valuable users may yield higher ROI.
- Predict & preempt churn risk and use customer-specific warning indicators to proactively intervene with at-risk users before they lapse.

### Strategic Recommendations:

1. **Improve Early-Stage Retention (First 1–2 Years)**  
   Since churn stabilizes around ~90% after 2–3 years, the first 12–24 months are critical.  
   - Implement onboarding incentives and loyalty programs.  
   - Use personalized welcome offers to increase engagement early.  

2. **Personalized Engagement & Targeted Offers**  
   Leverage customer data to make every interaction relevant.  
   - Deliver personalized promotions based on purchase history.  
   - Employ recommendation systems to encourage repeat purchases.  

3. **Proactive Churn Prevention**  
   Detect churn signals early and take action before customers leave.  
   - Monitor activity levels and purchase frequency.  
   - Intervene with special offers, reminders, or support outreach.  

4. **Win-Back Campaigns for High-Value Customers**  
   Focus retention resources where they matter most.  
   - Target high-LTV customers with exclusive win-back offers.  
   - Avoid broad campaigns that dilute retention impact.  

## Technical Details
- **Database:** PostgreSQL – for storing and querying customer and revenue data  
- **Analysis Tools:**  
  - **PostgreSQL** – performed SQL-based data analysis  
  - **DBeaver** – database management, query execution, and data exploration  
  - **VS Code** – SQL query editing, version control, and integration with project files  
- **Visualization:** ChatGPT – generated charts and insights

