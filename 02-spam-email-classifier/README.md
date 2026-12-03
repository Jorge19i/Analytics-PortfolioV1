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
Both models are evaluated on the 20% test set, which the models never see during training:

| Model | AUC | Accuracy |
|---|---|---|
| Logistic regression | 0.968 | 92.5% |
| **Random forest** | **0.982** | **95.2%** |

- The random forest is the better model: it separates spam from normal email almost perfectly.
- The strongest signals are the frequency of the characters **"!"** and **"$"**, words like **"remove"**, **"free"** and **"your"**, and long runs of capital letters.

## Charts
![ROC curves and top predictors](images/roc_and_importance.png)
*Left: ROC curves of both models on the test set. Right: the 12 variables the random forest relies on most. Chart made with Python (scikit-learn) using the same 80/20 split.*

## How to run
Open the project folder in RStudio, install the packages with `install.packages(c("caret", "pROC", "randomForest"))`, and run `spam_classifier.R`.
