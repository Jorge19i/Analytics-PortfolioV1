# Forecasting Mexico's mining and chemical industries (Stata)

**Course:** Generation of Future Scenarios with Predictive Analytics – Tecnológico de Monterrey (spring 2025)
**Type:** individual exercise
**Tools:** Stata (`arima`, `pergram`, `pac`, `regress`)

## Question
What will value added in Mexico's mining and chemical industries look like in the coming quarters, and how strongly does mining output move with mining prices?

## Data
`data/DatosMinQuim.xlsx` contains quarterly INEGI data from 1993Q1 to 2024Q3 (127 quarters):
- value added in mining and in the chemical industry;
- price indices for both sectors.

## The data at a glance
![Mining and chemical value added](images/mining_chemicals_series.png)
*Both series trend upwards, with a sharp fall in 2020, so the ARIMA models use one difference (d = 1). Chart made with Python from the project data; the Stata forecast graphs are saved in `output/` when you run the do-file.*

## Method
1. **Exploration:** periodogram (cycles) and partial autocorrelation for each series.
2. **ARIMA models:** several (p,d,q) combinations were compared; the selected models are those where every ARMA term is statistically significant.
3. **Dynamic forecasts** from 2024Q4, five quarters ahead.
4. **Log-log regression** of mining output on mining prices, to read the slope as an elasticity.

## Results
**Mining – ARIMA(2,1,2)**, 126 observations

| Term | Coefficient | p-value |
|---|---|---|
| AR(1) | 0.826 | <0.001 |
| AR(2) | −0.470 | <0.001 |
| MA(1) | −1.308 | <0.001 |
| MA(2) | 0.726 | <0.001 |

**Chemicals – ARIMA(1,1,2)**, 126 observations

| Term | Coefficient | p-value |
|---|---|---|
| AR(1) | 0.815 | <0.001 |
| MA(1) | −1.577 | <0.001 |
| MA(2) | 0.577 | 0.012 |
| Drift | 102.8 | <0.001 |

**Price elasticity (mining):** ln(output) = 11.11 + **0.286** · ln(price), with R² = 0.865 and 127 observations.
A 1% rise in mining prices is associated with about a 0.29% rise in mining value added.

![Price elasticity of mining output](images/price_elasticity.png)
*Log-log relation between mining prices and mining value added, 1993–2024.*

**Limitation:** both series trend over time, so part of this relationship may be spurious. A natural next step is a cointegration test or estimating the model in differences.

## How to run
Open Stata, set the working directory to this folder, and run `do forecast_mining_chemicals.do`. Graphs are saved in `output/`.
