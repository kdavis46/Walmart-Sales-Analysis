# Reproduce the sales analysis

[Results and interpretation](../README.md) · [Dashboard PDF](images/Walmart_Sales_dashboard.pdf) · [Power BI file](powerbi/Walmart_Sales_Project.pbix)

From this folder, connect psql to a fresh PostgreSQL database. Run the scripts together in one session.

```sh
psql -X -v ON_ERROR_STOP=1 -1 -d walmart -f sql/01_create_tables.sql -f sql/02_load_data.sql -f sql/03_analysis.sql
```

The local CSV loader treats NA values in features as missing. The training set contains observed sales. The test set omits the sales target and is excluded. Expect 421,570 detail rows and 6,435 store weeks. Open the PBIX in Power BI Desktop to explore the saved model. A refresh requires configuring the data source.
