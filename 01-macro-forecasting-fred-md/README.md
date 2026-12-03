# Macroeconomic forecasting with big data (FRED-MD)

**Course:** Big Data Applications – University of Bologna (exchange semester, spring 2024)
**Type:** team project
**Tools:** MATLAB, R (`glmnet`, `ggplot2`, `dplyr`)

## Question
Can a large panel of macroeconomic indicators improve the forecast of next month's **US industrial production**?

## Data
[FRED-MD](https://research.stlouisfed.org/econ/mccracken/fred-databases/), the monthly macroeconomic database of the Federal Reserve Bank of St. Louis
(McCracken & Ng, 2016): about 125 US series from 1959 onwards covering output, employment, housing, prices, money and financial markets.

- `data/fredmd_current.csv` – raw FRED-MD vintage used in the project (first row = transformation codes).
- `data/fredmd_clean.csv` – stationary, cleaned panel used for the ridge models. `INDPRO_shifted` is next month's industrial-production growth (the target).

## The data at a glance
![US industrial production growth](images/indpro_growth.png)
*The target: monthly growth of US industrial production, 1959–2024. Big falls stand out in the 1975, 2008 and 2020 recessions.*

![Variance explained by principal components](images/pca_variance.png)
*A few principal components summarise much of the panel: the first 5 explain about 41% of the variance of the 126 series. That's why a factor model can forecast with only a handful of variables.*

*Both charts were made with Python from the project data, for this README.*

## Method
1. **Make every series stationary and remove outliers** (`matlab/third_party/fredfactors.m`). Each series gets its official FRED-MD transformation (differences, log-differences), and outliers are replaced with missing values.
2. **Audit and clean missing values** (`matlab/step2_clean_missing_values.m`). We count the gaps in every series, drop the 5 series with long gaps, and trim the first 10 and last 2 months.
3. **Factor model** (`matlab/step3_pca_factor_forecast.m`). Principal components summarise the whole panel in a few common factors. The number of factors is chosen with the Alessi–Barigozzi–Capasso criterion, and industrial production is regressed on the factors (diffusion-index forecast, Stock & Watson 2002).
4. **Ridge regression** (`R/ridge_forecast.R`):
   - the penalty λ is chosen on a 671-month training sample and a hold-out test sample (grid of 100 values from 10⁻⁵ to 10⁵);
   - this is compared with the rule-of-thumb λ = p/√T;
   - 60 rolling one-step-ahead forecasts re-estimate the model every month, and their MSE is compared with a historical-mean benchmark;
   - the predictors with the largest coefficients are ranked.

## Pipeline
```mermaid
flowchart LR
  A[FRED-MD raw data<br/>126 monthly series] --> B[Stationarity transforms<br/>and outlier removal]
  B --> C[Missing-value audit<br/>and cleaning]
  C --> D[PCA factor model<br/>MATLAB]
  C --> E[Ridge regression<br/>R]
  D --> F[Forecast of next month's<br/>industrial production]
  E --> F
```

## How to run
- **MATLAB:** open the `matlab` folder and run `third_party/fredfactors.m`, then `step2_clean_missing_values.m`, then `step3_pca_factor_forecast.m`.
- **R:** open the project folder in RStudio, install the packages with `install.packages(c("glmnet", "ggplot2", "dplyr", "scales"))`, and run `R/ridge_forecast.R`.

## Credits
- `matlab/third_party/fredfactors.m`, `prepare_missing.m`, `remove_outliers.m`, `factors_em.m`, `mrsq.m`: Michael W. McCracken and Serena Ng, distributed with FRED-MD. The only change is the path to the data file.
- `matlab/third_party/ABC_crit.m`: implementation of the Alessi, Barigozzi & Capasso (2010) criterion for the number of factors.
- `step3_pca_factor_forecast.m` adapts a course template from *Machine Learning for Economists*.
