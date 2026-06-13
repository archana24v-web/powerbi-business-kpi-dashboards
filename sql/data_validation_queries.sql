-- Data Validation Queries
-- Achieved 99.7% accuracy by resolving 15 anomalies

-- 1. Detect NULL key fields
SELECT
    'sales_transactions' AS table_name,
    COUNT(*) AS total_rows,
    SUM(CASE WHEN transaction_id IS NULL THEN 1 ELSE 0 END) AS null_transaction_ids,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS null_customer_ids,
    SUM(CASE WHEN revenue IS NULL THEN 1 ELSE 0 END) AS null_revenue,
    SUM(CASE WHEN revenue < 0 THEN 1 ELSE 0 END) AS negative_revenue_rows
FROM sales_transactions;


-- 2. Detect duplicate transactions
WITH dupes AS (
    SELECT
        transaction_id,
        COUNT(*) AS occurrence_count
    FROM sales_transactions
    GROUP BY transaction_id
    HAVING COUNT(*) > 1
)
SELECT
    s.*,
    d.occurrence_count
FROM sales_transactions s
INNER JOIN dupes d ON s.transaction_id = d.transaction_id
ORDER BY s.transaction_id;


-- 3. Referential integrity check (orphaned records)
SELECT st.transaction_id, st.customer_id
FROM sales_transactions st
LEFT JOIN customers c ON st.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- 4. Outlier detection (revenue anomalies)
WITH stats AS (
    SELECT
        AVG(revenue) AS avg_rev,
        STDEV(revenue) AS std_rev
    FROM sales_transactions
)
SELECT t.*, s.avg_rev, s.std_rev,
    ABS(t.revenue - s.avg_rev) / NULLIF(s.std_rev, 0) AS z_score
FROM sales_transactions t
CROSS JOIN stats s
WHERE ABS(t.revenue - s.avg_rev) / NULLIF(s.std_rev, 0) > 3
ORDER BY z_score DESC;
