# 📊 Operation Analytics & Metric Spike Investigation  
**SQL • Power BI • Data Analysis • Product Analytics**

This project investigates two real-world analytics scenarios:

1. **Case Study 1 — Job Data Operational Analytics**  
2. **Case Study 2 — Investigating a Sudden Metric Spike**

It combines SQL analysis, Power BI dashboards, cohort retention, device engagement, and email funnel analysis to uncover operational inefficiencies and user behavior patterns.

---

# 📁 Project Structure

```
operation_analytics_metric_spike/
│
├── data/                 # All datasets (job_data, users, events, email_events)
├── sql/                  # SQL scripts for DB schema and analysis
├── dashboards/           # Power BI dashboards (.pbix)
├── reports/              # Final PDF/DOCX analysis report
├── images/               # Dashboard screenshots for README
└── README.md             # Project documentation
```

---

# 🛠 Tools & Technologies

- **MySQL Workbench** → SQL analysis  
- **Power BI Desktop** → Dashboards & visuals  
- **Excel / CSV** → Data preparation  
- **DAX** → Power BI calculations  
- **Python (optional)** → Validation & preprocessing  

---

# 📊 **Dataset Overview**

### **1. job_data**
Operational review events from November:
- job_id  
- actor_id  
- event type (decision / skip / transfer)  
- language  
- time_spent  
- org  
- ds (date)

### **2. users**
User account metadata:
- user_id  
- created_at  
- language  
- company_id  
- activated_at  
- state  

### **3. events**
User activity logs:
- user_id  
- occurred_at  
- device  
- event_type  
- event_name  
- location  

### **4. email_events**
User interactions with emails:
- action (sent / delivered / open / click)  
- user_id  
- occurred_at  

---

# 🧩 **Case Study 1 — Job Data Analysis**

This analysis focuses on **operational efficiency** for job reviewers.

### 🔍 **Key Questions**
- How many jobs were reviewed each hour?  
- What is the 7-day rolling throughput?  
- Which languages dominate the workload?  
- Are there duplicate rows (data quality check)?

---

## 📌 **Insights**

### ✔ 1. Jobs Reviewed Per Hour
- Peak job activity occurs between **11 AM – 1 PM**, indicating operational bottlenecks.
- Late-night hours (1 AM – 5 AM) show minimal reviewer activity.

### ✔ 2. Throughput Performance
- The 7-day rolling average shows **stable mid-month growth**.
- Small dips occur around weekends.

### ✔ 3. Language Share
- English and Hindi dominate workload.
- Several languages contribute <5%, indicating uneven distribution.

### ✔ 4. Data Quality
- Only a few duplicates detected → **strong data hygiene**.

---

# 📊 **Dashboard 1 — Operational Analytics (Power BI)**

Key visuals created:
- Jobs Reviewed Per Hour (Line Chart)  
- Rolling Throughput (Line Chart)  
- Language Share (Donut Chart)  
- Operational KPIs (Card visuals)

📸 *Screenshots can be added here from /images folder*

---

# 🧩 **Case Study 2 — Metric Spike Investigation**

This analysis reveals **why engagement spiked** during the month.

### 🔍 **Key Questions**
- How many users were active each day?  
- Did new user signups cause the spike?  
- What does retention look like?  
- Which devices contributed to the spike?  
- How effective were email campaigns?

---

# 📌 **Insights**

### ✔ 1. Daily Active Users (DAU)
- A clear activity surge is visible **mid-November**.
- This spike is driven by returning users, not new signups.

### ✔ 2. User Growth
- Signups remain stable, confirming **existing users caused the spike**.

### ✔ 3. Retention Analysis (Daily Cohort)
- Day-1 retention is strong.
- Engagement declines sharply after Day-3.

### ✔ 4. Device Engagement
- Spike driven mostly by **mobile users (iPhone + Samsung)**.

### ✔ 5. Email Funnel Performance
- Open rates stable through the month.
- **CTR increases during the spike**, indicating higher intent.

---

# 📊 **Dashboard 2 — User Spike & Engagement (Power BI)**

Power BI visuals include:
- DAU (Daily Active Users)  
- Signup Trends  
- Daily Retention Cohort  
- Device-Level Engagement  
- Email Funnel (sent → delivered → open → click)

📸 *Screenshots can be added here*

---

# 🧮 **SQL Scripts Included**

Inside `/sql`:
- **db_create.sql** → Database schema  
- **data_load.sql** → Import commands  
- **job_data_analysis.sql** → Case Study 1 queries  
- **spike_investigation.sql** → Case Study 2 queries  

---

# 📄 **Final Report**

A fully formatted DOCX report is included here:  
👉 `/reports/Operation_Analytics_Report.docx`

It contains:
- Executive summary  
- All visual insights  
- Detailed explanations  
- Recommendations  
- SQL & DAX appendix  

---

# 🧠 **Key Business Learnings**

- Engagement spikes often come from **existing user behavior**, not new users.  
- Device-level analysis reveals **where engagement is strongest**.  
- Rolling averages help detect meaningful throughput patterns.  
- Language-based workload distribution helps with **resource management**.  
- Email CTR can improve without changes to open rate → user intent changed.

---

# 🚀 **Next Steps / Improvements**

Future enhancements:
- Add anomaly detection for spike prediction  
- Include multi-month datasets  
- Build machine learning models for churn prediction  
- Integrate Python for automated reporting  

---

# 👤 **Author**

**Deepak**  
Data Analyst | SQL | Power BI | Product Analytics  

---

# ⭐ **If you like this project, feel free to ⭐ star this repo!**
