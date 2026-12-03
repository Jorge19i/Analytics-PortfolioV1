# Why did Bat Scooter sales drop after launch? (SQL + R + Tableau)

**Course:** Business Analytics Platforms for Organisations, Tecnológico de Monterrey (fall 2023)
**Type:** team project with Bruno Bermúdez Mora, Marcela Anaya Patiño and Eduardo Aldave Béjar
**Tools:** Snowflake SQL, R (`tidyverse`), Tableau

## Question
A few weeks after launching the Bat Scooter in 2019, the company saw a 20% drop in sales growth. We tested two hypotheses:
1. the drop is the normal settling of sales after a launch;
2. the marketing strategy was not attractive for this segment.

## Data
Six tables provided by the course: customers, dealerships, emails, products, sales and salespeople. They contain about 37,700 sales and 418,000 marketing emails. **The data is not included in this repository.**

## Method
1. **SQL (Snowflake)**, `sql/create_tables_snowflake.sql`: create the six tables, define the CSV file format, load the files from Azure Blob Storage, and check the result.
2. **R**, `R/prepare_data_for_tableau.R`: join and filter the tables to answer four questions, and export clean CSVs for Tableau:
   - Which dealership has the highest average sales per customer?
   - Is there a relation between the marketing emails and sales? This uses emails sent after launch, at least 30 days before the purchase, for online sales only.
   - How did Bat Scooter sales change over the years, and is there seasonality?
   - How are sales split by customer segment (state, gender, week after launch)?
3. **Tableau** dashboards to present the indicators.

## Results
- **Online Bat Scooter sales by year:**

| Year | Sales |
|---|---|
| 2019 (from June) | $372k |
| 2020 | $697k |
| 2021 | $756k |
| 2022 (partial) | $57k |

- **Seasonality:** sales are highest from January to April every year and lower in the second half. The launch happened in June, at the start of the weaker months, which supports hypothesis 1: the post-launch drop matches a normal seasonal pattern.

![Monthly sales by year](images/monthly_seasonality.png)
*Online Bat Scooter sales by month. Chart made with Python from the project data.*
- **Emails:** the number of customers receiving Bat Scooter emails did not follow the sales curve, so we found no relation between the email campaigns and sales.
- **Customer segments:** sales are split almost equally between women and men (3,678 vs 3,650 buyers). In the first weeks after launch, California, Texas and Florida had the largest share of sales.

## Dashboard
![Tableau dashboard](images/tableau_dashboard.png)
*Our Tableau dashboard: sales by dealership, by gender, by state, 2019 vs 2020 monthly sales, and marketing emails over time.*

![Sales by state](images/sales_by_state.png)
*Share of Bat Scooter sales by state. California, Texas and Florida lead.*

## My role
Data preparation in R and the email-vs-sales analysis, plus part of the report.
