SET search_path = lab1, pg_catalog;

-- Анализ исходных данных: по 1000 строк и уникальных товаров в каждом файле.
SELECT source_file, count(*) AS source_rows, count(DISTINCT sale_product_id) AS product_ids
FROM mock_data GROUP BY source_file ORDER BY source_file;

SELECT count(DISTINCT id) AS distinct_source_ids,
       count(DISTINCT customer_email) AS customer_emails,
       count(DISTINCT seller_email) AS seller_emails,
       count(DISTINCT store_email) AS store_emails,
       count(DISTINCT supplier_email) AS supplier_emails,
       count(DISTINCT product_name) AS product_names,
       count(*) FILTER (WHERE product_price * sale_quantity <> sale_total_price) AS price_mismatches
FROM mock_data;

-- После загрузки число продаж, количество единиц и сумма должны совпадать.
SELECT 'mock_data' AS table_name, count(*) AS sales,
       sum(sale_quantity) AS units, sum(sale_total_price) AS revenue
FROM mock_data
UNION ALL
SELECT 'fact_sales', count(*), sum(quantity), sum(total_price)
FROM fact_sales;

-- Продажи по кварталам и категориям товаров.
SELECT d.year, d.quarter, c.name AS category, count(*) AS sales,
       sum(f.quantity) AS units, sum(f.total_price) AS revenue
FROM fact_sales f
JOIN dim_date d USING (sale_date)
JOIN dim_product p USING (product_id)
JOIN dim_product_category c USING (category_id)
GROUP BY d.year, d.quarter, c.name
ORDER BY d.year, d.quarter, c.name;

RESET search_path;
