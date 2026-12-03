## Bat Scooter (product_id 7) - data prep in R for the Tableau dashboards
library(tidyverse)

## Load the tables exported from Snowflake
customers   <- read.csv("data/customers.csv")
dealerships <- read.csv("data/dealerships.csv")
emails      <- read.csv("data/emails.csv")
products    <- read.csv("data/products.csv")
sales       <- read.csv("data/sales.csv")
salespeople <- read.csv("data/salespeople.csv")

sales$sales_transaction_date <- as.Date(sales$sales_transaction_date)

## How are Bat Scooter sales distributed between customer segments
## and how has that changed over time?
bat_sales <- filter(sales, product_id == 7)
bat_sales_customers <- inner_join(bat_sales, customers, join_by(customer_id))
bat_sales_customers$num_of_week <- strftime(bat_sales_customers$sales_transaction_date, format = "%V")

write.csv(bat_sales_customers, file = "BatSalesCustomers.csv")

## Is there a relation between the emails sent to customers and the sales?
bat_sales_email <- bat_sales
email_dates <- emails
names(email_dates)[names(email_dates) == "sent_date"] <- "Date"
names(bat_sales_email)[names(bat_sales_email) == "sales_transaction_date"] <- "Date"
email_dates$Date <- as.Date(email_dates$Date)

EmailsXSales <- merge(email_dates, bat_sales_email, by = "customer_id")
# emails sent before the purchase and after the launch (June 7, 2019), internet sales only
EmailsXSales <- subset(EmailsXSales, Date.x < Date.y)
EmailsXSales <- subset(EmailsXSales, as.Date("2019-06-07") < Date.x)
EmailsXSales <- subset(EmailsXSales, channel == "internet")
# only the emails that could have a discount for the Bat Scooter
EmailsXSales <- EmailsXSales %>%
  filter(email_subject %in% c("We Really Outdid Ourselves this Year",
                              "Save the Planet with some Holiday Savings."))
EmailsXSales <- EmailsXSales[EmailsXSales$Date.x <= EmailsXSales$Date.y - 30, ]

write.csv(EmailsXSales, file = "EmailsXSales.csv", row.names = FALSE)

## Which dealership has the highest average sales per customer?
df1 <- merge(customers, sales)
promventas <- df1 %>%
  group_by(dealership_id) %>%
  summarise(avg_sales_x_client = mean(sales_amount)) %>%
  arrange(desc(avg_sales_x_client))

write.csv(promventas, "VentasPorDealership.csv")

## How have Bat Scooter sales changed over the years, is there seasonality?
consulta1 <- inner_join(sales, products, by = "product_id")
consulta_bat <- consulta1 %>%
  filter(product_id == 7, channel == "internet") %>%
  dplyr::select(sales_transaction_date, sales_amount)

consulta_bat_final <- consulta_bat %>%
  group_by(year = year(sales_transaction_date)) %>%
  summarise(total_sales = sum(sales_amount))

consulta_bat_month <- consulta_bat %>%
  group_by(year = year(sales_transaction_date),
           month = month(sales_transaction_date)) %>%
  summarise(total_sales = sum(sales_amount))

write.csv(consulta_bat_final, file = "VentasBatScooterGeneral.csv", row.names = FALSE)
write.csv(consulta_bat_month, file = "VentasBatScooterMes.csv", row.names = FALSE)
