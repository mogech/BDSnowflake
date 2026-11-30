BEGIN;
SET LOCAL search_path = lab1, pg_catalog;

CREATE TABLE dim_country (
    country_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE
);
CREATE TABLE dim_product_category (
    category_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE
);
CREATE TABLE dim_brand (
    brand_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE
);
CREATE TABLE dim_pet_category (
    pet_category_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL UNIQUE
);

CREATE TABLE dim_customer (
    customer_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name text,
    last_name text,
    age integer,
    email text NOT NULL UNIQUE,
    country_id integer NOT NULL REFERENCES dim_country,
    postal_code text,
    pet_type text,
    pet_name text,
    pet_breed text
);

CREATE TABLE dim_seller (
    seller_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name text,
    last_name text,
    email text NOT NULL UNIQUE,
    country_id integer NOT NULL REFERENCES dim_country,
    postal_code text
);

CREATE TABLE dim_store (
    store_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text,
    location text,
    city text,
    state text,
    country_id integer NOT NULL REFERENCES dim_country,
    phone text,
    email text NOT NULL UNIQUE
);

CREATE TABLE dim_supplier (
    supplier_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text,
    contact text,
    email text NOT NULL UNIQUE,
    phone text,
    address text,
    city text,
    country_id integer NOT NULL REFERENCES dim_country
);

CREATE TABLE dim_product (
    product_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source_file text NOT NULL,
    source_product_id integer NOT NULL,
    name text,
    category_id integer NOT NULL REFERENCES dim_product_category,
    price numeric,
    quantity integer,
    pet_category_id integer NOT NULL REFERENCES dim_pet_category,
    weight numeric,
    color text,
    size text,
    brand_id integer NOT NULL REFERENCES dim_brand,
    material text,
    description text,
    rating numeric,
    reviews integer,
    release_date date,
    expiry_date date,
    UNIQUE (source_file, source_product_id)
);

CREATE TABLE dim_date (
    sale_date date PRIMARY KEY,
    year integer NOT NULL,
    quarter integer NOT NULL,
    month integer NOT NULL,
    day integer NOT NULL
);

CREATE TABLE fact_sales (
    source_file text NOT NULL,
    source_id integer NOT NULL,
    sale_date date NOT NULL REFERENCES dim_date,
    customer_id integer NOT NULL REFERENCES dim_customer,
    seller_id integer NOT NULL REFERENCES dim_seller,
    product_id integer NOT NULL REFERENCES dim_product,
    store_id integer NOT NULL REFERENCES dim_store,
    supplier_id integer NOT NULL REFERENCES dim_supplier,
    quantity integer NOT NULL,
    total_price numeric NOT NULL,
    PRIMARY KEY (source_file, source_id)
);
COMMIT;
