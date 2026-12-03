# Forecasting soft-drink demand in the Guadalajara Metropolitan Area

**Course:** Introduction to Econometrics – Tecnológico de Monterrey (fall 2023)
**Type:** team project with Marcela Anaya Patiño, Lia Sandoval Sarmiento and Efrén Emiliano Villalobos Herrera
**Tools:** R (`forecast`, `urca`, `ggplot2`)

## Question
How can a Coca-Cola bottler forecast monthly sales of its flagship brands in the Guadalajara Metropolitan Area, and do external factors such as foreign investment, price and weather improve the forecast?

## Data
Monthly company sales for 2015–2018 were provided by the course. **They are not included in this repository.**
We complemented them with public data:
- price indices from INEGI;
- foreign direct investment in Jalisco from the Government of Jalisco;
- average temperature from WeatherSpark.

## Method and results
**Part 1 – Regression (quarterly data)**
- On their own, foreign direct investment (adjusted R² = 0.336) and price (adjusted R² = 0.111) were weak. Average temperature was the strongest single driver (adjusted R² = 0.589).
- The final multiple regression combined all three: **adjusted R² = 0.716** (F-test p < 0.001). Temperature was the only significant variable (p < 0.001): hotter months sell more.

**Part 2 – Time series (monthly data)**, in `sales_time_series.Rmd`
- Exploration: seasonal plots, KPSS stationarity tests, ACF/PACF.
- Candidate models:

| Model | AIC | Ljung-Box p-value |
|---|---|---|
| ARIMA(2,1,0) | 1022.6 | 0.41 |
| Seasonal ARIMA(0,0,1)(0,1,1) | 1025.6 | 0.038 (residual autocorrelation) |
| auto.arima: ARIMA(1,0,0)(1,1,0) | – | 0.21 |
| **SARIMAX(1,1,0)(1,1,0) + PCA of investment, price and weather** | **989.5** | **0.48** |

The SARIMAX model had the best fit (lowest AIC) and no evidence of residual autocorrelation. We recommended it for forecasts up to 12 months ahead.

## Charts
![Seasonal plot of monthly sales](images/seasonal_plot.png)
*Monthly sales by year: every year sales peak around May and fall towards November, which is why we used seasonal models.*

![Observed vs predicted sales](images/regression_observed_vs_predicted.png)
*Multiple regression (quarterly data): observed vs predicted sales. Adjusted R² = 0.716.*

![SARIMAX forecast](images/sarimax_forecast.png)
*Forecast from the SARIMAX model with the PCA of investment, price and weather as regressors.*

*Charts from our project reports.*

## My role
Data collection, statistical modelling in R and writing of the report, together with my teammates.

## How to run
Put the monthly data in `data/coca_sales_monthly.csv` with the columns `Sales`, `Investment`, `Price` and `Weather`. Then open `sales_time_series.Rmd` in RStudio and click **Knit**.
