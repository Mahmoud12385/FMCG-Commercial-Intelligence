# Business Problem – Shams Cola

## 1. Business Context

Shams Cola is a fictional FMCG beverage company operating in the Egyptian market. Its product portfolio includes carbonated drinks and beverages across multiple brands, packaging types, and flavors.

The company operates through a distribution network of 2,500 stores across different geographical territories, supported by 250 sales representatives.

Its sales operations cover three main channels:

- **Traditional Trade:** Kiosks, groceries, and mini-markets.
- **Modern Trade:** Supermarkets, hypermarkets, and retail chains.
- **HORECA:** Hotels, restaurants, and cafés.

The company operates in a competitive market where sales performance, profitability, product availability, and distribution efficiency are important to business success.

## 2. Business Problem

Management needs a reliable way to understand sales performance, evaluate profitability, and identify inventory availability issues across its products, stores, sales channels, and geographical territories.

Although the company has data from sales transactions, sales targets, field visits, product information, and market research, these data sources need to be integrated and analyzed to support informed business decisions.

The objective of this project is to develop an end-to-end Business Intelligence solution that transforms the available data into meaningful business insights and interactive dashboards.

## 3. Business Objectives

The project focuses on three main business requirements:

### 3.1 Sales Performance

Evaluate sales performance across products, brands, geographical territories, stores, and sales channels.

Key business questions:

- How are sales performing across different geographical territories?
- Which products and brands contribute most to net sales?
- Which sales channels and order sources generate the highest revenue?
- How does actual sales performance compare with monthly sales targets?
- What are the return rates and main return reasons?
- How does the company's market share compare with competitors across regions?

### 3.2 Profitability Analysis

Understand the company's gross profitability and identify the factors affecting profit margins.

Key business questions:

- What is the gross profit and gross profit margin across products and brands?
- Which products and brands generate the highest gross profit?
- How do profit margins differ across sales channels and geographical territories?
- How do discounts and promotional activities relate to sales and gross profitability?

### 3.3 Inventory Optimization

Evaluate product availability and identify potential distribution and inventory issues.

Key business questions:

- Which products experience the highest out-of-stock frequency?
- Which stores and geographical territories have the most availability issues?
- What proportion of field visits result in actual orders?
- How can field visit information help identify potential distribution inefficiencies?

## 4. Project Scope

### In Scope

- Data auditing and quality assessment.
- Data cleaning and preparation using Python.
- Relational data modeling and business analysis using SQL Server.
- KPI development and interactive dashboards using Power BI.
- Business insights and actionable recommendations based on the available data.

### Out of Scope

- Sales forecasting and predictive modeling.
- Real-time inventory tracking.
- Calculating exact lost sales caused by stockouts without supporting sales-loss data.
- Proving promotional Return on Investment without a reliable estimate of incremental sales and associated costs.

## 5. Data Sources

The project uses 10 CSV datasets divided into two categories.

**Fact Tables:**
- Fact_Sales
- Fact_Visits
- Fact_Targets
- Fact_Market_Share

**Dimension Tables:**
- Dim_Calendar
- Dim_Geography
- Dim_Products
- Dim_Promotions
- Dim_Salesmen
- Dim_Stores

These datasets provide information about sales transactions, store visits, sales targets, market share, products, promotions, sales representatives, and geographical distribution.

## 6. Technology Stack

| Tool | Purpose |
|---|---|
| Python | Data auditing, cleaning, and exploratory analysis |
| SQL Server | Database management, data modeling, and business queries |
| Power BI | Data visualization, KPI monitoring, and interactive dashboards |

## 7. Expected Deliverables

- A cleaned and validated analytical dataset.
- A structured SQL Server database.
- Reusable SQL queries and views for business analysis.
- Interactive Power BI dashboards covering the three business requirements.
- Evidence-based business insights and recommendations.

## 8. Expected Business Value

The solution aims to help management:

- Understand the main drivers of sales performance.
- Identify products, brands, and channels with stronger profitability.
- Monitor sales target achievement.
- Detect geographical and store-level availability issues.
- Make more informed decisions about sales operations and resource allocation.
