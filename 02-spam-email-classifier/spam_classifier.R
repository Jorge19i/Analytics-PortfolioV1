# Spam classifier - logistic regression vs random forest
# Data: Spambase (4,601 emails, 57 features), type = 1 is spam

library(caret)
library(pROC)
library(randomForest)

spam <- read.csv("data/spam.csv")
spam$type <- factor(spam$type, levels = c(0, 1), labels = c("not_spam", "spam"))

sum(is.na(spam))
prop.table(table(spam$type)) * 100   # 39.4% spam, 60.6% not spam

# 80/20 split
set.seed(19)
train_index <- createDataPartition(spam$type, p = 0.8, list = FALSE)
train <- spam[train_index, ]
test  <- spam[-train_index, ]

# Binary logistic regression
logit_model <- glm(type ~ ., data = train, family = "binomial")
logit_probs <- predict(logit_model, newdata = test, type = "response")

# ROC curve
logit_roc <- roc(test$type, logit_probs)
plot(logit_roc)
auc(logit_roc)

# Create an object to plot the 95% CI (default)
ciobj <- ci.se(logit_roc)
# Insert the CI
plot(ciobj, type = "shape", col = "#1c61b6AA")

logit_class <- factor(ifelse(logit_probs > 0.5, "spam", "not_spam"),
                      levels = levels(test$type))
confusionMatrix(logit_class, test$type, positive = "spam")

# Random forest
set.seed(19)
rf_model <- randomForest(type ~ ., data = train, ntree = 100, importance = TRUE)
rf_class <- predict(rf_model, newdata = test)
confusionMatrix(rf_class, test$type, positive = "spam")

rf_probs <- predict(rf_model, newdata = test, type = "prob")[, "spam"]
rf_roc <- roc(test$type, rf_probs)
auc(rf_roc)

plot(logit_roc, col = "blue")
lines(rf_roc, col = "darkgreen")
legend("bottomright", legend = c("Logistic regression", "Random forest"),
       col = c("blue", "darkgreen"), lwd = 2)

varImpPlot(rf_model, n.var = 15)
