# 🏥 Healthcare Analytics: Admissions, Conditions & Billing Insights

## 📌 Project Overview

This project focuses on **end-to-end healthcare data analysis**, combining **SQL (PostgreSQL)** for data cleaning and analysis with **Power BI** for interactive dashboarding. The objective is to extract meaningful insights related to **patient admissions, medical conditions, length of stay, billing patterns, gender distribution, and insurance providers**.

The project simulates a real-world healthcare analytics workflow — from raw data exploration to business-driven insights and visualization.

---

## 🎯 Objectives

* Clean and standardize raw healthcare data using SQL
* Create a structured analytical table for reporting
* Answer key healthcare business questions using SQL queries
* Visualize trends and insights through an interactive Power BI dashboard
* Provide data-driven insights to support healthcare planning and decision-making

---

## 🛠️ Tools & Technologies Used

* **Database:** PostgreSQL
* **Query Language:** SQL (CTEs, Aggregations, Window Functions)
* **Visualization Tool:** Power BI
* **Data Analysis Concepts:**

  * Data Cleaning & Transformation
  * Exploratory Data Analysis (EDA)
  * Business Intelligence (BI)

---

## 🗂️ Dataset Overview

The dataset contains hospital-level patient records including:

* Demographics (Age, Gender)
* Admission & Discharge dates
* Medical conditions
* Admission types
* Medications and test results
* Billing amounts
* Insurance providers

Before analysis, the dataset was assessed for:

* Duplicate records ✅ (None found)
* Missing values ✅ (No critical missing data)

---

## 🔄 Data Preparation & Modeling (SQL)

### 1. Initial Data Exploration

A quick inspection was done to understand the schema and data distribution.

### 2. Data Cleaning & Transformation

Using **CTEs**, the following transformations were applied:

* Standardized text fields using `TRIM()` and `INITCAP()`
* Converted data types (age, billing amount, dates)
* Created derived columns:

  * **Admission Year**
  * **Length of Stay** (calculated from admission and discharge dates)

A temporary analytical table **`hospital_records`** was created for downstream analysis.

### 3. Data Quality Checks

* Duplicate ID validation
* Column-wise NULL checks

Result: **Clean, analysis-ready dataset** 🎯

---

## 📊 Business Questions Answered (SQL)

### 1. Patient Admissions Analysis

**Question:** How many patients are admitted each year per hospital?

* Identifies hospital workload trends
* Helps compare yearly admission volumes

### 2. Length of Stay Analysis

**Question:** What is the average length of stay per hospital and admission type?

* Reveals operational efficiency
* Highlights admission types requiring longer care

### 3. Medical Condition Impact

**Question:** Which medical conditions are associated with the longest hospital stays?

* Supports resource planning
* Identifies high-risk conditions

### 4. Billing & Insurance Insights

**Question:** How does billed amount vary by hospital and insurance provider?

* Compares payer-wise billing patterns
* Highlights high-value insurance partnerships

### 5. Medication Trends

**Question:** Which medications are most commonly prescribed for each medical condition?

* Uses window functions (`DENSE_RANK`)
* Identifies condition-specific prescription patterns

---

## 📈 Power BI Dashboard Overview

The Power BI dashboard provides an **interactive and executive-level view** of healthcare insights.

### 🔹 Key Dashboard Metrics

* **Total Patients:** 55.5K
* **Average Billed Amount:** 25.54K
* **Top Diagnosed Condition:** Arthritis
* **Top Prescribed Medication:** Lipitor
* **Average Patient Age:** 52 years

### 🔹 Visual Insights

#### 1. Medical Conditions Distribution (%)

* Conditions such as **Arthritis, Diabetes, Hypertension, Obesity, Cancer, and Asthma** show a nearly even distribution
* Arthritis emerges as the most diagnosed condition

#### 2. Billing Trends by Year

* Median billed amount fluctuates across years
* Peaks observed in **2021 and 2023**, followed by a slight decline in 2024

#### 3. Insurance Provider Analysis

* Major contributors include:

  * Cigna
  * Medicare
  * Blue Cross
  * UnitedHealthcare
  * Aetna
* Useful for payer performance comparison

#### 4. Gender-Based Hospitalization

* Gender distribution is highly balanced:

  * **Male:** 50.04%
  * **Female:** 49.96%
* Indicates equitable healthcare access across genders

---

## 🧠 Key Insights & Findings

* Patient admissions and medical conditions are **evenly distributed**, indicating broad healthcare demand
* **Arthritis** is the most common diagnosis and drives significant hospital stays
* Billing amounts vary moderately year-over-year, suggesting pricing or policy impacts
* Insurance billing is dominated by a few major providers
* Gender-wise hospitalization is almost perfectly balanced

---

## 🚀 Conclusion

This project demonstrates how **SQL-powered data preparation** combined with **Power BI visualization** can deliver actionable healthcare insights. The approach mirrors real-world analytics workflows used in hospitals, insurance firms, and healthcare consulting.

The analysis supports:

* Better healthcare planning
* Resource allocation
* Financial and operational decision-making

---

## 📎 Future Enhancements

* Add predictive analysis for length of stay
* Include diagnosis severity scoring
* Integrate cost optimization insights
* Automate data refresh in Power BI

---

⭐ *If you found this project insightful, feel free to explore, fork, or share!*
