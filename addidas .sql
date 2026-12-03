CREATE TABLE adidas_raw (
    product_name TEXT,
    model_number TEXT,
    currency TEXT,
    price_local REAL,
    sale_price_local REAL,
    gender_segment TEXT,
    size_label TEXT,
    category TEXT,
    subcategory TEXT,
    product_id TEXT,
    sku TEXT,
    base_model_number TEXT,
    brand_name TEXT,
    size_count INTEGER,
    size_labels TEXT,
    available_size_count REAL,
    availability TEXT,
    availability_units REAL,
    availability_status TEXT,
    in_stock INTEGER,
    discount_pct REAL,
    rating REAL,
    rating_count REAL,
    badge_texts TEXT,
    product_url TEXT,
    seen_market_count INTEGER
);


PRAGMA table_info(adidas_raw);

SELECT COUNT(*) AS total_records
FROM adidas_raw;

SELECT COUNT(*) AS total_records
FROM adidas_raw;

CREATE TABLE products (
    sku TEXT PRIMARY KEY,
    product_id TEXT,
    product_name TEXT,
    model_number TEXT,
    base_model_number TEXT,
    brand_name TEXT,
    currency TEXT,
    price_local REAL,
    sale_price_local REAL,
    gender_segment TEXT,
    size_label TEXT,
    category TEXT,
    subcategory TEXT,
    size_count INTEGER,
    size_labels TEXT,
    available_size_count REAL,
    availability TEXT,
    availability_units REAL,
    availability_status TEXT,
    in_stock INTEGER,
    discount_pct REAL,
    rating REAL,
    rating_count REAL,
    badge_texts TEXT,
    product_url TEXT,
    seen_market_count INTEGER
);

INSERT OR REPLACE INTO products
SELECT
    sku,
    product_id,
    product_name,
    model_number,
    base_model_number,
    brand_name,
    currency,
    price_local,
    sale_price_local,
    gender_segment,
    size_label,
    category,
    subcategory,
    size_count,
    size_labels,
    available_size_count,
    availability,
    availability_units,
    availability_status,
    in_stock,
    discount_pct,
    rating,
    rating_count,
    badge_texts,
    product_url,
    seen_market_count
FROM adidas_raw
WHERE sku IS NOT NULL;


SELECT COUNT(*) AS total_products
FROM products;

SELECT
    sku,
    COUNT(*) AS duplicate_count
FROM adidas_raw
GROUP BY sku
HAVING COUNT(*) > 1;


SELECT *
FROM products
WHERE product_name IS NULL
   OR TRIM(product_name) = '';
   
SELECT
    sku,
    product_name,
    price_local,
    sale_price_local
FROM products
WHERE price_local IS NULL
   OR sale_price_local IS NULL;