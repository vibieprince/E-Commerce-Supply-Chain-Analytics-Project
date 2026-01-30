
# 🚀 E-Commerce Supply Chain Analytics & Customer Intelligence Platform

## 📌 Overview
This project demonstrates an **end-to-end modern analytics platform** built using **Microsoft Fabric, dbt, SQL, and Machine Learning** to analyze customer behavior, supply chain efficiency, and business risks in an e-commerce ecosystem.

The solution follows **industry-standard data architecture**:
- **Bronze → Silver → Gold layers**
- Feature-ready **ML pipeline**
- Business-friendly **Power BI dashboards**

---

## 🎯 Business Problem
E-commerce companies face challenges such as:
- High order cancellations and returns
- Poor delivery experience
- Low customer loyalty
- Payment failures
- Lack of customer segmentation for targeted actions

This project answers:
- **Who are our valuable customers?**
- **Which customers are high-risk?**
- **Which operational issues impact revenue the most?**
- **How can ML help segment customers for action?**

---

## 🏗️ Architecture
![Project Architecture](images/architecture.png)

---

## 🧱 Data Layers Explained

### 🔹 Bronze Layer (Raw but Trusted)
- Light cleaning
- Type casting
- Schema standardization
- No business logic

**Examples**
- `bronze_orders`
- `bronze_payments`

---

### 🔸 Silver Layer (Business-Ready)
- Clean dimensions and facts
- Aggregated behavioral metrics
- Feature engineering

**Key Tables**
- `dim_customers`
- `fact_orders_clean`
- `silver_customer_features`

**Features Engineered**
- Order frequency
- Cancellation rate
- Return rate
- Payment success rate
- Delivery quality
- Customer recency

---

### 🟡 Gold Layer (Decision-Ready)
- Consumer-specific datasets
- ML outputs integrated

**Key Tables**
- `gold_customer_360`
- `gold_customer_segments`
- `gold_customer_ml_features` (View)

---

## 🤖 Machine Learning Pipeline

### Objective
Uncover **hidden customer behavior patterns** using unsupervised learning.

### Steps
1. Feature selection from `silver_customer_features`
2. Missing value handling
3. Feature scaling
4. One-hot encoding
5. KMeans clustering
6. Business interpretation of clusters

### Output
Each customer is tagged with:
- `customer_cluster`
- `customer_segment` (business-readable)

**Example Segments**
- Regular Reliable Customers
- High Cancellation Risk
- Return Abusers
- Low-Value One-Time Customers

---

## 📊 Power BI Consumption Layer
![Power BI Dashboard](images/powerbi_dashboard.png)

Dashboards enable:
- Customer segmentation analysis
- Revenue by customer segment
- Cancellation & return risk monitoring
- Delivery performance tracking
- Payment success trends

---

## 🧪 Data Quality & Testing
Implemented **63+ dbt tests**, including:
- Not null
- Unique keys
- Accepted values
- Business logic validations

---

## 🛠️ Tech Stack

| Layer | Technology |
|-----|-----------|
| Storage | Microsoft Fabric Lakehouse |
| Warehouse | Fabric Data Warehouse |
| Transformations | dbt |
| ML | Python, Pandas, scikit-learn |
| Visualization | Power BI |
| Version Control | Git |

---

## 📈 Business Impact
- Enables targeted marketing campaigns
- Reduces revenue leakage from returns
- Identifies operational bottlenecks
- Improves customer experience
- ML-driven decision support

---

## 🔮 Future Enhancements
- Incremental dbt models
- Scheduled ML retraining
- Customer Lifetime Value prediction
- Real-time streaming ingestion
- A/B experimentation framework

---

## ▶️ How to Run
```bash
dbt run
dbt test
```

---

## 🏁 Final Note
This project demonstrates **real-world analytics engineering + ML integration**, suitable for Data Analyst, Analytics Engineer, and Data Scientist roles.
