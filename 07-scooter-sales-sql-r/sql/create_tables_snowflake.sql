use database SCOOTERS;

// start by creating the tables
create or replace table customers
(
customer_id integer,
title string,
first_name string,
last_name string,
suffix string,
email string,
gender string,
ip_address string,
phone string,
street_address string,
city string,
state string,
postal_code string,
latitude float,
longitude float,
date_added timestamp
);

create or replace table dealerships
(
dealership_id integer,
street_address string,
city string,
state string,
postal_code string,
latitude float,
longitude float,
date_opened timestamp,
date_closed timestamp
);

create or replace table emails
(
email_id integer,
customer_id integer,
email_subject string,
opened string,
clicked string,
bounced string,
sent_date timestamp,
opened_date timestamp,
clicked_date timestamp
);

create or replace table products
(
product_id integer,
model string,
year integer,
product_type string,
base_msrp float,
production_start_date timestamp,
production_end_date timestamp
);

create or replace table sales
(
customer_id integer,
product_id integer,
sales_transaction_date timestamp,
sales_amount float,
channel string,
dealership_id integer
);

create or replace table salespeople
(
salesperson_id integer,
dealership_id integer,
title string,
first_name string,
last_name string,
suffix string,
username string,
gender string,
hire_date timestamp,
termination_date timestamp
);

// csv format
create or replace file format csv type='csv'
compression = 'auto' field_delimiter = ',' record_delimiter = '\n'
skip_header = 1 field_optionally_enclosed_by = '\042' trim_space = false
error_on_column_count_mismatch = false escape = 'none' escape_unenclosed_field =
'\134'
date_format = 'auto' timestamp_format = 'auto' null_if = ('');

create stage azure_stage
URL = 'azure://sparkscoot.blob.core.windows.net/data';

list @azure_stage;

copy into customers from @azure_stage
FILE_FORMAT = (FORMAT_NAME = csv)
PATTERN='.*customers.*.csv';
copy into dealerships from @azure_stage
FILE_FORMAT = (FORMAT_NAME = csv)
PATTERN='.*dealerships.*.csv';
copy into emails from @azure_stage
FILE_FORMAT = (FORMAT_NAME = csv)
PATTERN='.*emails.*.csv';
copy into products from @azure_stage
FILE_FORMAT = (FORMAT_NAME = csv)
PATTERN='.*products.*.csv';
copy into sales from @azure_stage
FILE_FORMAT = (FORMAT_NAME = csv)
PATTERN='.*sales.*.csv';
copy into salespeople from @azure_stage
FILE_FORMAT = (FORMAT_NAME = csv)
PATTERN='.*salespeople.*.csv';

select * from sales limit 10;
