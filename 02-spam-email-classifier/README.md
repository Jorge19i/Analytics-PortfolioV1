# Spam email classifier: logistic regression vs random forest

**Course:** Data Mining – Tecnológico de Monterrey (fall 2023)
**Type:** individual project
**Tools:** R (`caret`, `pROC`, `randomForest`)

## Question
Can we tell whether an email is spam from simple text features, such as how often certain words appear or how long the runs of capital letters are?

## Data
`data/spam.csv` is the **Spambase** dataset (Hopkins, Reeber, Forman & Suermondt, 1999; UCI Machine Learning Repository, licence CC BY 4.0).
It has 4,601 emails and 57 numeric features. About **39.4% of the emails are spam** and 60.6% are not.

## Method
1. Check class balance and missing values.
2. Stratified **80/20 train/test split**.
3. **Binary logistic regression**: predicted probabilities, ROC curve with a 95% confidence band, AUC, and a confusion matrix at a 0.5 threshold.
4. **Random forest** (100 trees): confusion matrix, ROC/AUC, and the 15 most important variables.
5. Compare both models on the same test set.

## Results
Run `spam_classifier.R` to get the test-set AUC, accuracy, sensitivity and specificity for both models.

In the original coursework, the logistic regression reached an **AUC of about 0.97**, but it was measured on the same data the model was trained on.
This version evaluates both models on the held-out 20% test set, which gives a fairer estimate of real performance.

## Charts
![ROC curve](images/roc_curve_coursework.png)
*ROC curve of the logistic regression from my coursework report. That version was measured on the training data; the cleaned script draws the same curve on the test set.*

## How to run
Open the project folder in RStudio, install the packages with `install.packages(c("caret", "pROC", "randomForest"))`, and run `spam_classifier.R`.
