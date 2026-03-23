-- dw_queries.sql
-- Part 3 - Analytical Queries
-- Student: bitsom_ba_2511999

-- Q1: Total sales revenue by product category for each month
SELECT
    dd.year,
    dd.month_num,
    dd.month_name,
    dp.product_category,
    SUM(fs.total_revenue)  AS gross_revenue,
    SUM(fs.net_revenue)    AS net_revenue,
    SUM(fs.quantity_sold)  AS total_units_sold
FROM fact_sales fs
JOIN dim_date    dd ON fs.date_id    = dd.date_id
JOIN dim_product dp ON fs.product_id = dp.product_id
GROUP BY dd.year, dd.month_num, dd.month_name, dp.product_category
ORDER BY dd.year, dd.month_num, dp.product_category;

-- Q2: Top 2 performing stores by total revenue
SELECT
    ds.store_id,
    ds.store_name,
    ds.store_city,
    SUM(fs.net_revenue)   AS total_net_revenue,
    SUM(fs.quantity_sold) AS total_units_sold,
    COUNT(fs.sale_id)     AS total_transactions
FROM fact_sales fs
JOIN dim_store ds ON fs.store_id = ds.store_id
GROUP BY ds.store_id, ds.store_name, ds.store_city
ORDER BY total_net_revenue DESC
LIMIT 2;

-- Q3: Month-over-month sales trend across all stores
SELECT
    dd.year,
    dd.month_num,
    dd.month_name,
    SUM(fs.net_revenue)                                          AS monthly_revenue,
    LAG(SUM(fs.net_revenue)) OVER (ORDER BY dd.year, dd.month_num) AS prev_month_revenue,
    ROUND(
        (SUM(fs.net_revenue) - LAG(SUM(fs.net_revenue)) OVER (ORDER BY dd.year, dd.month_num))
        / NULLIF(LAG(SUM(fs.net_revenue)) OVER (ORDER BY dd.year, dd.month_num), 0) * 100,
        2
    ) AS mom_growth_percent
FROM fact_sales fs
JOIN dim_date dd ON fs.date_id = dd.date_id
GROUP BY dd.year, dd.month_num, dd.month_name
ORDER BY dd.year, dd.month_num;
