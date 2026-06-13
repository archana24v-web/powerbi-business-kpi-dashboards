# Data Model Documentation

## Star Schema Design

```
                    ┌─────────────┐
                    │  dim_date    │
                    └─────┬─────┘
                           │
┌────────────┐       │       ┌────────────┐
│ dim_customer├───► fct_sales ◄───┤ dim_product │
└────────────┘       │       └────────────┘
                           │
                    ┌─────┴─────┐
                    │ dim_region  │
                    └───────────┘
```

## Tables

### fct_sales (fact table)
- transaction_id (PK)
- customer_id (FK)
- product_id (FK)
- date_id (FK)
- region_id (FK)
- revenue
- quantity
- cost
- profit_margin

### dim_customer
- customer_id (PK)
- customer_name
- segment
- region
- acquisition_date

### dim_date
- date_id (PK)
- date, year, quarter, month, week
- is_weekday, is_holiday
- fiscal_year, fiscal_quarter
