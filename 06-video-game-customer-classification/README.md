# Video game store: predicting the type of purchase (LDA vs QDA)

**Course:** Data Mining, Tecnológico de Monterrey (fall 2023)
**Type:** individual project
**Tools:** R (`MASS`, `caret`, `klaR`)

## Question
Can a video game store predict whether a customer will buy nothing, spend less than $3,000 or spend more than $3,000, based on their age, the price of their phone, their gender and whether they bought before?

## Data
`data/videojuegos.xlsx` is a course dataset with 300 customers. About 74% made no purchase, 13% spent less than $3,000 and 13% spent more than $3,000.

## Method
- Stratified 80/20 train/test split, with the variables centred and scaled using the training data.
- **Quadratic discriminant analysis (QDA)** compared with **linear discriminant analysis (LDA)**.
- Partition plots (`partimat`) to see how each pair of variables separates the three groups.
- Accuracy compared with a naive baseline that always predicts "no purchase".

## Results
- QDA reached **87.9% accuracy** and LDA **86.2%** on the 20% test set, against about 74% for the naive baseline.
- QDA did better because it doesn't assume all groups have the same variance.
- **Age** is the main driver of whether a customer buys at all: 88% of the buyers are under 30.
- **Phone price** separates the big spenders: every customer who spent over $3,000 has a phone worth more than $10,000 MXN.
- **Business takeaway:** target advertising by age, and offer the more expensive products to customers with high-end phones.

## Chart
![Customers by age, phone price and purchase](images/customers_age_phone.png)
*Buyers are concentrated among younger customers, and big spenders (blue) all have expensive phones. Because the groups are separated by curved rather than straight boundaries, QDA fits better than LDA. Chart made with Python from the project data.*


## How to run
Open the folder in RStudio, install the packages with `install.packages(c("readxl", "dplyr", "caret", "MASS", "klaR"))`, and run `lda_qda_classification.R`.
