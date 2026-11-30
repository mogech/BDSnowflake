BEGIN;
SET LOCAL search_path = lab1, pg_catalog;

INSERT INTO dim_country (name)
SELECT customer_country FROM mock_data UNION
SELECT seller_country FROM mock_data UNION
SELECT store_country FROM mock_data UNION
SELECT supplier_country FROM mock_data;

INSERT INTO dim_product_category (name)
SELECT DISTINCT product_category FROM mock_data;

INSERT INTO dim_brand (name)
SELECT DISTINCT product_brand FROM mock_data;

INSERT INTO dim_pet_category (name)
SELECT DISTINCT pet_category FROM mock_data;

INSERT INTO dim_customer (first_name, last_name, age, email, country_id, postal_code, pet_type, pet_name, pet_breed)
SELECT DISTINCT m.customer_first_name,
       m.customer_last_name,
       m.customer_age,
       m.customer_email,
       c.country_id,
       m.customer_postal_code,
       m.customer_pet_type,
       m.customer_pet_name,
       m.customer_pet_breed
FROM mock_data m
JOIN dim_country c ON c.name = m.customer_country;

INSERT INTO dim_seller (first_name, last_name, email, country_id, postal_code)
SELECT DISTINCT m.seller_first_name,
       m.seller_last_name,
       m.seller_email,
       c.country_id,
       m.seller_postal_code
FROM mock_data m
JOIN dim_country c ON c.name = m.seller_country;

INSERT INTO dim_store (name, location, city, state, country_id, phone, email)
SELECT DISTINCT m.store_name,
       m.store_location,
       m.store_city,
       m.store_state,
       c.country_id,
       m.store_phone,
       m.store_email
FROM mock_data m
JOIN dim_country c ON c.name = m.store_country;

INSERT INTO dim_supplier (name, contact, email, phone, address, city, country_id)
SELECT DISTINCT m.supplier_name,
       m.supplier_contact,
       m.supplier_email,
       m.supplier_phone,
       m.supplier_address,
       m.supplier_city,
       c.country_id
FROM mock_data m
JOIN dim_country c ON c.name = m.supplier_country;

INSERT INTO dim_product (
    source_file, source_product_id, name, category_id, price, quantity,
    pet_category_id, weight, color, size, brand_id, material, description,
    rating, reviews, release_date, expiry_date
)
SELECT DISTINCT m.source_file, m.sale_product_id, m.product_name, c.category_id,
       m.product_price, m.product_quantity, p.pet_category_id, m.product_weight,
       m.product_color, m.product_size, b.brand_id, m.product_material,
       m.product_description, m.product_rating, m.product_reviews,
       m.product_release_date, m.product_expiry_date
FROM mock_data m
JOIN dim_product_category c ON c.name = m.product_category
JOIN dim_pet_category p ON p.name = m.pet_category
JOIN dim_brand b ON b.name = m.product_brand;

INSERT INTO dim_date (sale_date, year, quarter, month, day)
SELECT DISTINCT sale_date, extract(year FROM sale_date), extract(quarter FROM sale_date),
       extract(month FROM sale_date), extract(day FROM sale_date)
FROM mock_data;

INSERT INTO fact_sales (
    source_file, source_id, sale_date, customer_id, seller_id,
    product_id, store_id, supplier_id, quantity, total_price
)
SELECT m.source_file, m.id, m.sale_date, c.customer_id, s.seller_id,
       p.product_id, st.store_id, su.supplier_id, m.sale_quantity, m.sale_total_price
FROM mock_data m
JOIN dim_customer c ON c.email = m.customer_email
JOIN dim_seller s ON s.email = m.seller_email
JOIN dim_product p ON (p.source_file, p.source_product_id) = (m.source_file, m.sale_product_id)
JOIN dim_store st ON st.email = m.store_email
JOIN dim_supplier su ON su.email = m.supplier_email;

COMMIT;
