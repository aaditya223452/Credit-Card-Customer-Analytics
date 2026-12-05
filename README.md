# 💳 Credit Card Customer Analytics – Customer Attrition & Spending Analysis

*Analyzing customer behavior, credit card usage, transaction activity, and attrition patterns to generate actionable business insights using Python, SQL Server, and Power BI.*

---

## 📌 Table of Contents

- [Overview](#overview)
- [Business Problem](#business-problem)
- [Dataset](#dataset)
- [Tools & Technologies](#tools--technologies)
- [Project Structure](#project-structure)
- [Data Cleaning & Preparation](#data-cleaning--preparation)
- [Exploratory Data Analysis (EDA)](#exploratory-data-analysis-eda)
- [SQL Analysis](#sql-analysis)
- [Key Findings](#key-findings)
- [Power BI Dashboard](#power-bi-dashboard)
- [Business Recommendations](#business-recommendations)

---

## 📊 Overview

This project analyzes credit card customer data to understand customer attrition, spending behavior, transaction activity, and engagement patterns.

An end-to-end data analytics workflow was performed using:

- **Python** for data cleaning and exploratory data analysis.
- **SQL Server** for querying data and answering business questions.
- **Power BI** for building an interactive two-page dashboard.

The objective is to identify customer behavior patterns and provide insights that can help improve customer retention and engagement.

---

## 🎯 Business Problem

Customer attrition is an important challenge for credit card businesses. Understanding customer demographics, spending patterns, and transaction behavior can help businesses identify areas where customer engagement and retention strategies may be improved.

This project aims to:

- Analyze customer attrition patterns.
- Understand customer distribution across demographic groups.
- Examine credit card spending and transaction activity.
- Compare customer engagement across attrition categories.
- Explore credit limit and card category patterns.
- Present insights through an interactive dashboard.

---

## 📁 Dataset

The analysis uses the **BankChurners.csv** dataset.

**Dataset Overview:**

- Total Records: 10,127 customers
- Columns: 21 analytical columns after removing two precomputed classifier columns
- Data Type: Customer-level credit card summary data
- Format: CSV

The dataset contains customer demographics, account information, credit limits, transaction activity, and attrition status.

**Note:** The dataset contains customer-level summary information, not individual transaction-by-transaction records.

---

## 🛠️ Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **SQL:** Microsoft SQL Server, SQL Server Management Studio (SSMS)
- **Power BI:** Interactive dashboards, charts, KPI cards, slicers
- **Jupyter Notebook / Google Colab:** Data cleaning and EDA
- **GitHub:** Project documentation and version control

---

## 🗂️ Project Structure

```text
Credit_Card_Customer_Analytics/
│
├── Dataset/
│   └── BankChurners_Cleaned_Final.csv
│
├── Python/
│   └── Credit_Card_Customer_Analytics.ipynb
│
├── SQL/
│   └── Credit_Card_Analysis.sql
│
├── PowerBI/
│   └── Credit_Card_Customer_Dashboard.pbix
│
├── Dashboard_Images/
│   ├── Executive_Overview.png
│   └── Customer_Spending_Engagement.png
│
└── README.md
```

---

## 🧹 Data Cleaning & Preparation

Data cleaning and preparation were performed using Python.

Key preparation steps included:

- Loaded the original customer dataset using Pandas.
- Reviewed the dataset structure and column information.
- Removed two precomputed Naive Bayes classifier columns that were not required for the analysis.
- Prepared the cleaned analytical dataset.
- Exported the cleaned data for further analysis.

**Final cleaned dataset:** `BankChurners_Cleaned_Final.csv`

---

## 🔍 Exploratory Data Analysis (EDA)

Exploratory Data Analysis was performed to understand customer characteristics and behavior.

The analysis focused on:

**1. Customer Demographics**
- Customer distribution by gender.
- Customer distribution across age groups.

**2. Customer Attrition**
- Attrited versus existing customer distribution.
- Attrition patterns across gender and age groups.

**3. Spending & Transaction Activity**
- Average transaction amount.
- Average transaction count.
- Customer transaction behavior.

**4. Credit Card Usage**
- Credit limit across card categories.
- Average utilization ratio.
- Transaction activity by attrition status.

---

## 🗄️ SQL Analysis

SQL Server was used to perform business-oriented analysis on the cleaned customer dataset.

The SQL analysis focused on:

- Total customer and attrition analysis.
- Customer segmentation and demographic analysis.
- Attrition comparison across customer groups.
- Spending and transaction activity analysis.
- Credit limit and card category analysis.
- Customer engagement comparisons.

SQL queries helped organize the data and answer key business questions.

---

## 📈 Key Findings

1. **Total Customers:** The dataset contains 10,127 customer records.

2. **Customer Attrition:** 1,627 customers are classified as attrited.

3. **Attrition Rate:** Approximately 16.07% of customers in the dataset are classified as attrited.

4. **Customer Demographics:** Gender and age-group comparisons help examine how attrition is distributed across customer segments.

5. **Transaction Behavior:** Transaction amount and transaction count provide useful measures for understanding customer spending and engagement.

6. **Card Usage:** Credit limit and utilization ratio help examine customer credit usage patterns.

7. **Customer Engagement:** Comparing transaction activity between attrited and existing customers helps explore differences in engagement.

---

## 📊 Power BI Dashboard

An interactive Power BI dashboard was developed with two pages.

### 1. Executive Overview

This page provides a high-level view of customer attrition and customer demographics.

**Key Elements:**
- KPI cards
- Customer attrition overview
- Attrition by gender
- Attrition by age group
- Interactive slicers

![Executive Overview Dashboard](Dashboard_Images/Executive_Overview.png)

### 2. Customer Spending & Engagement

This page focuses on customer transaction behavior and credit card usage.

**Key Elements:**
- Average transaction amount
- Average transaction count
- Average credit limit
- Average utilization ratio
- Transaction amount and count analysis
- Credit limit by card category
- Transaction activity by attrition status
- Interactive slicers

![Customer Spending & Engagement Dashboard](Dashboard_Images/Customer_Spending_Engagement.png)

---

## 💡 Business Recommendations

Based on the analysis, businesses can consider the following actions:

- **Improve Customer Retention:** Monitor attrition patterns across customer segments and develop targeted retention strategies.
- **Strengthen Customer Engagement:** Encourage regular card usage through relevant customer engagement initiatives.
- **Understand Spending Behavior:** Use transaction amount and frequency to better understand customer activity.
- **Review Credit Utilization:** Monitor utilization patterns to understand how customers use their available credit.
- **Segment Customers:** Use demographic and card-related information to develop more relevant customer strategies.
- **Monitor Attrition Trends:** Track customer attrition indicators regularly to support data-driven decisions.

---

## 👨‍💻 Author

**Aaditya Rajput**  
Aspiring Data Analyst

**Skills:** Python | SQL Server | Power BI | Data Analytics

🔗 **GitHub:** [aaditya223452](https://github.com/aaditya223452)

---

*Thank you for visiting this project!*
