# 📊 Power BI Business KPI Dashboards

> 8 interactive executive dashboards for **Sales, Finance & Operations** KPIs built during internship at Besant Technologies — powered by Power BI, DAX, Power Query, and SQL Server.

[![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=flat&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=flat&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/sql-server)
[![DAX](https://img.shields.io/badge/DAX-0078D4?style=flat&logo=microsoft&logoColor=white)]()
[![RLS](https://img.shields.io/badge/RLS%20Enabled-30%20Roles-green)]()

---

## 📈 Project Overview

Designed and delivered 8 production-ready Power BI dashboards for executive reporting, tracking business performance across Sales, Finance, and Operations domains with full Row-Level Security (RLS) enforcement.

### Key Metrics
| Metric | Result |
|---|---|
| 📊 Dashboards Built | 8 interactive reports |
| 👥 User Roles Secured | 30 RLS roles |
| 🗄️ Records Analyzed | 50K+ dataset |
| ✅ Data Accuracy Achieved | 99.7% |
| 🔍 Anomalies Resolved | 15 data issues fixed |
| 💼 Domains Covered | Sales, Finance, Operations |

---

## 📁 Project Structure

```
powerbi-business-kpi-dashboards/
├── README.md
├── dashboards/
│   ├── 01_sales_performance/
│   │   ├── sales_performance.md
│   │   └── dax_measures.md
│   ├── 02_finance_overview/
│   │   ├── finance_overview.md
│   │   └── dax_measures.md
│   ├── 03_operations_kpi/
│   │   └── operations_kpi.md
│   ├── 04_revenue_trends/
│   │   └── revenue_trends.md
│   ├── 05_expense_analysis/
│   │   └── expense_analysis.md
│   ├── 06_customer_segmentation/
│   │   └── customer_segmentation.md
│   ├── 07_inventory_ops/
│   │   └── inventory_ops.md
│   └── 08_executive_summary/
│       └── executive_summary.md
├── sql/
│   ├── sales_kpi_queries.sql
│   ├── finance_kpi_queries.sql
│   └── data_validation_queries.sql
├── dax/
│   ├── sales_measures.dax
│   └── finance_measures.dax
├── rls/
│   └── rls_role_setup.md
└── docs/
    └── data_model.md
```

---

## 🚀 Dashboards Built

| # | Dashboard | Domain | Key Visuals |
|---|---|---|---|
| 1 | Sales Performance | Sales | Revenue trends, regional breakdown, YoY growth |
| 2 | Finance Overview | Finance | P&L summary, budget vs actuals, cash flow |
| 3 | Operations KPI | Operations | SLA adherence, throughput, cycle times |
| 4 | Revenue Trends | Finance | Monthly/quarterly revenue, forecasting |
| 5 | Expense Analysis | Finance | Cost center breakdown, variance analysis |
| 6 | Customer Segmentation | Sales | RFM analysis, customer tiers |
| 7 | Inventory & Ops | Operations | Stock levels, turnover, fulfillment rates |
| 8 | Executive Summary | All | Single-page C-suite view of all KPIs |

---

## 🔐 Row-Level Security (RLS)

Implemented RLS for **30 user roles** ensuring each business unit only sees its own data:

```
Org Hierarchy
└── C-Suite (All data)
    ├── Sales Director (All regions)
    │   ├── Regional Manager — North
    │   ├── Regional Manager — South
    │   └── Regional Manager — West
    ├── Finance Director (All finance)
    │   ├── Finance Analyst — OPEX
    │   └── Finance Analyst — CAPEX
    └── Operations Director
        ├── Ops Manager — Region A
        └── Ops Manager — Region B
```

---

## 🧠 DAX Highlights

```dax
-- YoY Revenue Growth
YoY Revenue Growth % =
DIVIDE(
    [Total Revenue] - CALCULATE([Total Revenue], SAMEPERIODLASTYEAR('Date'[Date])),
    CALCULATE([Total Revenue], SAMEPERIODLASTYEAR('Date'[Date]))
)

-- Running Total
Running Total Revenue =
CALCULATE(
    [Total Revenue],
    FILTER(
        ALL('Date'),
        'Date'[Date] <= MAX('Date'[Date])
    )
)

-- Budget Variance
Budget Variance % =
DIVIDE([Actual Spend] - [Budget Amount], [Budget Amount])
```

---

## 🗄️ SQL Optimization

Executed complex queries on **50K record datasets** in SSMS:

```sql
-- Sales KPI with window functions
SELECT
    region,
    sales_rep,
    revenue,
    SUM(revenue) OVER (PARTITION BY region ORDER BY sale_date
                       ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_revenue,
    RANK() OVER (PARTITION BY region ORDER BY revenue DESC) AS revenue_rank,
    LAG(revenue, 1) OVER (PARTITION BY sales_rep ORDER BY sale_date) AS prev_period_revenue,
    ROUND(100.0 * (revenue - LAG(revenue,1) OVER
        (PARTITION BY sales_rep ORDER BY sale_date)) /
        NULLIF(LAG(revenue,1) OVER
        (PARTITION BY sales_rep ORDER BY sale_date), 0), 2) AS mom_growth_pct
FROM sales_transactions
WHERE sale_date >= '2019-01-01';
```

---

## ✅ Data Quality

- Identified and resolved **15 data anomalies** across source systems
- Achieved **99.7% data accuracy** across all reporting pipelines
- Established data validation best practices for ongoing report pipelines

---

## 🛠️ Tech Stack

| Tool | Usage |
|---|---|
| **Power BI Desktop** | Dashboard development |
| **DAX** | KPI measures, time intelligence |
| **Power Query (M)** | Data transformation |
| **SQL Server (SSMS)** | Source data queries |
| **RLS** | Role-based data security |

---

## 👤 Author

**Ashok Chowdary** — Data Engineer | Power BI PL-300 Certified
- 🔗 [LinkedIn](https://www.linkedin.com/in/ashok-s1)
- 📧 ashoknaidu98765@gmail.com
