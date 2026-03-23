## ETL Decisions

### Decision 1 — Standardizing Date Formats

Problem: The raw retail_transactions.csv had dates in multiple formats, some were DD/MM/YYYY, some MM-DD-YYYY, some already in YYYY-MM-DD. If you load them as-it-is, date-based grouping breaks completely. A query grouping by month would mix up January and December entries depending on which format a row happened to use.

Resolution: During transformation, all date strings were converted to YYYY-MM-DD before loading. The dim_date table uses a DATE type for full_date which enforces this. The date_id surrogate key is stored as an integer in YYYYMMDD format (e.g., 20240105) so range filtering is just a numeric comparison.

### Decision 2 — Normalizing Product Category Casing

Problem: The product_category column had the same categories written in different cases, "electronics", "Electronics", "ELECTRONICS" all appeared in the raw data. This causes GROUP BY to treat them as separate categories, so revenue reports would show three rows for electronics instead of one.

Resolution: All category values were lowercased first and then converted to title case before loading into dim_product. So "ELECTRONICS" and "electronics" both become "Electronics".

### Decision 3 — Handling NULL Values in Revenue Columns

Problem: Several rows in the raw file had NULL or blank values in total_revenue and discount_amount. Leaving NULLs in fact table columns means SUM() aggregations silently skip those rows, which understates revenue in every report. It's the kind of bug that's hard to notice until someone cross checks the numbers manually.

Resolution: For discount_amount, NULLs were replaced with 0.00 since no discount entry just means no discount was applied. For total_revenue, if quantity and unit_price were both available, the value was recalculated as quantity * unit_price. Rows where both total_revenue and quantity were NULL were excluded from the load and written to an error log for manual review rather than guessing a value.
