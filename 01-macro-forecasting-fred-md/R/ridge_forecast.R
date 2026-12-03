# Ridge regression to forecast industrial production (INDPRO) with FRED-MD
# INDPRO_shifted = next month's INDPRO, the rest of the columns are predictors

library(glmnet)
library(ggplot2)
library(dplyr)

md <- read.csv("data/fredmd_clean.csv")
md <- md[!is.na(md$INDPRO_shifted), ]   # last month has no target

target <- "INDPRO_shifted"
X_all <- as.matrix(md[, setdiff(names(md), target)])
y_all <- md[[target]]

# Best lambda selection
set.seed(123)
train_index <- 1:671
test_index  <- 672:nrow(md)

X_train <- X_all[train_index, ];  y_train <- y_all[train_index]
X_test  <- X_all[test_index, ];   y_test  <- y_all[test_index]

lambda_values <- 10^seq(-5, 5, length = 100)

# MSE for each lambda
mse_by_lambda <- sapply(lambda_values, function(lambda) {
  fit <- glmnet(X_train, y_train, alpha = 0, lambda = lambda)
  predictions <- predict(fit, s = lambda, newx = X_test)
  mean((y_test - predictions)^2)
})
lambda_results <- data.frame(lambda = lambda_values, MSE = mse_by_lambda)
lambda_results$lambda[which.min(lambda_results$MSE)]

ggplot(lambda_results, aes(x = lambda, y = MSE)) +
  geom_line(color = "purple") +
  scale_x_log10(labels = scales::comma, breaks = 10^seq(-4, 4, by = 1)) +
  labs(x = "Lambda (log scale)", y = "Mean Squared Error",
       title = "MSE vs Lambda for Ridge Regression") +
  theme_minimal()

# lambda = p / sqrt(T)
p <- ncol(X_train)
t <- nrow(X_train)
lambda_rule <- p / sqrt(t)
lambda_rule

# Rolling forecast for the last 60 months, re-estimating every month
n_forecasts <- 60
predicted <- numeric(n_forecasts)
actual    <- numeric(n_forecasts)

for (i in 1:n_forecasts) {
  last_train <- 669 + i
  fit <- glmnet(X_all[1:last_train, ], y_all[1:last_train],
                alpha = 0, lambda = lambda_rule)
  next_row <- X_all[last_train + 1, , drop = FALSE]
  predicted[i] <- as.numeric(predict(fit, s = lambda_rule, newx = next_row))
  actual[i]    <- y_all[last_train + 1]
}

comparison <- data.frame(Actual = actual, Predicted = predicted)
mse_ridge <- mean((comparison$Actual - comparison$Predicted)^2)

# benchmark: historical mean up to each month
benchmark <- sapply(1:n_forecasts, function(i) mean(y_all[1:(669 + i)]))
mse_benchmark <- mean((actual - benchmark)^2)

mse_ridge
mse_benchmark

ggplot(comparison, aes(x = seq_along(Actual))) +
  geom_line(aes(y = Actual, color = "Actual")) +
  geom_line(aes(y = Predicted, color = "Ridge")) +
  labs(x = "Month", y = "INDPRO growth", color = NULL) +
  theme_minimal()

# Predictors with the biggest coefficients
coefficients <- as.matrix(coef(fit))
colnames(coefficients) <- "Coefficient"
coefficients <- as.data.frame(coefficients)
coefficients$Predictor <- rownames(coefficients)
top_coefficients <- coefficients %>%
  filter(Predictor != "(Intercept)") %>%
  arrange(desc(abs(Coefficient))) %>%
  head(15)
top_coefficients
