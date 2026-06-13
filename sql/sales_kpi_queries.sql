-- Sales KPI Queries for Power BI Dashboard
-- Dataset: 50K+ sales transaction records in SQL Server

-- 1. Monthly Revenue by Region
SELECT
    FORMAT(sale_date, 'yyyy-MM') AS sale_month,
    region,
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(transaction_id) AS total_transactions,
    SUM(revenue) AS total_revenue,
    AVG(revenue) AS avg_transaction_value,
    SUM(revenue) - LAG(SUM(revenue)) OVER (
        PARTITION BY region ORDER BY FORMAT(sale_date, 'yyyy-MM')
    ) AS mom_revenue_change
FROM sales_transactions
GROUP BY FORMAT(sale_date, 'yyyy-MM'), region
ORDER BY sale_month, region;


-- 2. Top 10 Sales Reps by Revenue (YTD)
WITH ytd_sales AS (
    SELECT
        sales_rep_id,
        sales_rep_name,
        SUM(revenue) AS ytd_revenue,
        COUNT(DISTINCT customer_id) AS customers_acquired,
        RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
    FROM sales_transactions
    WHERE YEAR(sale_date) = YEAR(GETDATE())
    GROUP BY sales_rep_id, sales_rep_name
)
SELECT TOP 10 * FROM ytd_sales ORDER BY revenue_rank;


-- 3. Sales Funnel Conversion
WITH funnel AS (
    SELECT
        stage,
        COUNT(*) AS count_in_stage,
        FIRST_VALUE(COUNT(*)) OVER (
            ORDER BY stage_order
            ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
        ) AS top_of_funnel
    FROM sales_pipeline
    GROUP BY stage, stage_order
)
SELECT
    stage,
    count_in_stage,
    ROUND(100.0 * count_in_stage / top_of_funnel, 2) AS conversion_pct
FROM funnel
ORDER BY stage_order;


-- 4. Customer Segmentation (RFM Analysis)
WITH rfm AS (
    SELECT
        customer_id,
        DATEDIFF(DAY, MAX(sale_date), GETDATE())   AS recency_days,
        COUNT(transaction_id)                       AS frequency,
        SUM(revenue)                                AS monetary_value
    FROM sales_transactions
    GROUP BY customer_id
),
scored AS (
    SELECT *,
        NTILE(5) OVER (ORDER BY recency_days ASC)     AS r_score,
        NTILE(5) OVER (ORDER BY frequency DESC)        AS f_score,
        NTILE(5) OVER (ORDER BY monetary_value DESC)   AS m_score
    FROM rfm
)
SELECT
    customer_id,
    recency_days, frequency, monetary_value,
    r_score, f_score, m_score,
    r_score + f_score + m_score AS rfm_total,
    CASE
        WHEN r_score + f_score + m_score >= 13 THEN 'Champions'
        WHEN r_score + f_score + m_score >= 10 THEN 'Loyal Customers'
        WHEN r_score + f_score + m_score >= 7  THEN 'Potential Loyalists'
        WHEN r_score >= 4                       THEN 'Recent Customers'
        ELSE 'At Risk'
    END AS customer_segment
FROM scored;
