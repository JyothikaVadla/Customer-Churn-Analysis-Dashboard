# 📊 Customer Churn Analysis Dashboard

## 📌 Project Overview

This project analyzes customer churn data to identify the main factors that influence customers leaving a telecom service.

The project uses **data analysis and visualization** to understand customer behavior, churn patterns, contract types, payment methods, internet services, tenure, technical support, and customer risk levels.

The analysis is presented through an interactive **Power BI dashboard with two pages**.

---

# 🛠️ Tools & Technologies

- Microsoft Excel
- SQL
- Power BI
- DAX

---

# 📊 Dashboard Pages

## 1️⃣ Customer Churn Analysis Dashboard

This dashboard provides an overview of customer churn.

### Key KPIs

- Total Customers: **7,043**
- Churned Customers: **1,869**
- Churn Rate: **26.54%**

### Analysis Included

- Contract Type vs Churn
- Internet Service vs Churn
- Payment Method vs Churn
- Churn by Customer Tenure
- Tech Support vs Churn

---

## 2️⃣ Customer Risk Analysis

This dashboard focuses on identifying customers based on their risk category.

### Risk Categories

- 🔴 High Risk Customers: **1,024**
- 🟠 Medium Risk Customers: **845**
- 🟢 Low Risk Customers: **5,174**
- High Risk Percentage: **14.54%**

### Analysis Included

- Customer Risk Distribution
- Risk Category by Contract
- Risk Category by Tenure
- Top 10 High-Risk Customers
- Interactive Slicers

---

# 🔍 Key Insights

- Customers with **month-to-month contracts** show higher churn.
- Contract type plays an important role in customer retention.
- Internet service type is associated with different churn patterns.
- Payment method can influence customer churn behavior.
- Customers with lower tenure may require more attention for retention.
- Technical support availability can affect customer retention.
- Customer risk analysis helps identify customers who may need proactive retention strategies.

---

# 📂 Project Structure

```text
Customer-Churn-Analysis/
│
├── Customer_Churn_Analysis_Dashboard.pbix
│
├── Dataset/
│   └── customer_churn.csv
│
├── SQL/
│   └── customer_churn.sql
│
├── Dashboard_Screenshots/
│   ├── Customer_Churn_Dashboard.png
│   └── Customer_Risk_Analysis.png
│
└── README.md
