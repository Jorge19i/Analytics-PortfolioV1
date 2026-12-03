# Analytics portfolio – Jorge Ibarra Cortés

Selected quantitative projects from my **B.S. in Business Intelligence at Tecnológico de Monterrey** (Mexico, 2021–2025)
and my exchange semester at the **University of Bologna** (Italy, 2024).
They cover forecasting, machine learning, econometrics and data engineering in **R, Python, SQL, MATLAB and Stata**.

| # | Project | Methods | Tools | Type |
|---|---------|---------|-------|------|
| 1 | [Macroeconomic forecasting with big data (FRED-MD)](01-macro-forecasting-fred-md) | Stationarity transforms, EM imputation, PCA factor model, ridge regression, rolling out-of-sample forecasts | MATLAB, R | Team, University of Bologna |
| 2 | [Spam email classifier](02-spam-email-classifier) | Logistic regression, random forest, train/test split, ROC/AUC, confusion matrix | R | Individual |
| 3 | [Soft-drink demand forecasting](03-coca-cola-demand-forecasting) | Multiple regression, ARIMA, seasonal ARIMA, SARIMAX with PCA regressors, Ljung-Box, AIC | R | Team |
| 4 | [Mining and chemical industry forecasts](04-mining-chemicals-forecasting-stata) | ARIMA model selection, dynamic forecasts, log-log elasticity regression | Stata | Individual |
| 5 | [Bank branch location analysis](05-bank-branch-location-python) | Data collection and merging, geodesic distances, census-block geodata, reverse geocoding API | Python (pandas) | Team |
| 6 | [Video game store purchase prediction](06-video-game-customer-classification) | LDA vs QDA, train/test split, baseline comparison | R | Individual |
| 7 | [Scooter sales drop analysis](07-scooter-sales-sql-r) | Cloud data loading, table design, joins and filters, KPI preparation for Tableau | Snowflake SQL, R, Tableau | Team |
| 8 | [Energy production and consumption in the Americas](08-energy-analysis-latam) | Data cleaning, visualisation, robust regression projections | R | Team |

Each folder has its own README with the business question, the method, the main results and how to run the code.

## Notes
- **Team projects** list the team members and my role.
- **Third-party code** (the FRED-MD processing functions by McCracken & Ng and the Alessi–Barigozzi–Capasso factor criterion) is kept in a separate `third_party` folder and credited to its authors.
- **Company data** provided by courses (sales of a beverage bottler, bank-challenge files) is not published; the READMEs explain what each script expects.
