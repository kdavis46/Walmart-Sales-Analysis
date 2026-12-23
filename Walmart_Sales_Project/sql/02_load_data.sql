-- Run with psql from Walmart_Sales_Project in a new database.
\copy stores FROM 'Data/stores.csv' CSV HEADER
\copy features FROM 'Data/features.csv' WITH (FORMAT csv, HEADER true, NULL 'NA')
\copy sales FROM 'Data/train.csv' CSV HEADER
