CREATE TABLE sales (
    store INT,
    dept INT,
    sale_date DATE,
    weekly_sales NUMERIC,
    is_holiday BOOLEAN,
    PRIMARY KEY (store, dept, sale_date)
);

CREATE TABLE features (
    store INT,
    feature_date DATE,
    temperature NUMERIC,
    fuel_price NUMERIC,
    markdown1 NUMERIC,
    markdown2 NUMERIC,
    markdown3 NUMERIC,
    markdown4 NUMERIC,
    markdown5 NUMERIC,
    cpi NUMERIC,
    unemployment NUMERIC,
    is_holiday BOOLEAN,
    PRIMARY KEY (store, feature_date)
);

CREATE TABLE stores (
    store INT PRIMARY KEY,
    type VARCHAR(1),
    size INT
);
