WITH daily_totals AS (
    SELECT
        DATE(transaction_time) AS txn_date,
        SUM(transaction_amount) AS daily_total
    FROM transactions
    GROUP BY DATE(transaction_time)
),
rolling_avg AS (
    SELECT
        txn_date,
        AVG(daily_total) OVER (
            ORDER BY txn_date
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS rolling_3day_avg
    FROM daily_totals
)
SELECT
    rolling_3day_avg
FROM rolling_avg
WHERE txn_date = '2021-01-31';
