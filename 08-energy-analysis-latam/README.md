# Energy production and consumption in five American countries (R)

**Course:** Business Analytics, Tecnológico de Monterrey (spring 2023)
**Type:** team project with Marcela Anaya Patiño and Efrén Emiliano Villalobos Herrera; I wrote the individual report
**Tools:** R (`dplyr`, `ggplot2`, `MASS`)

## Question
An energy retailer operating in Mexico, Canada, Brazil, Venezuela and Haiti wants to know whether it should move from oil towards other energy sources. Where is energy demand growing, and which countries produce less energy than they consume?

## Data
Public energy datasets, filtered to the five countries and saved in `data/`:
- `energy_by_type.csv`: consumption, production, GDP and population by energy type, 1980–2019.
- `world_energy_consumption.csv`: yearly changes in oil, gas and coal production and consumption.
- `un_energy_statistics.csv`: UN energy statistics by country and year.

## Method
- Data cleaning and filtering with `dplyr`; totals and oil are removed where they would distort the comparison.
- Charts with `ggplot2`:
  - consumption over time;
  - consumption by energy type;
  - average surplus or deficit of production since 1980 by energy type;
  - GDP vs energy production;
  - changes in oil production.
- Robust linear regression (`rlm`) to project energy consumption in Brazil and Mexico, and the change in oil production, up to 2030.

## Main findings
- **Consumption:** energy consumption roughly tripled in Brazil (3.9 → 12.6) and doubled in Mexico (3.8 → 8.0) between 1980 and 2019. Canada stayed the largest consumer, Venezuela fell after 2010, and Haiti's consumption is very small.
- **Deficits:** Mexico and Brazil consume more coal and natural gas than they produce, so they depend on outside supply. That makes them the most interesting markets for new generation. Canada has a large surplus of natural gas.
- **Oil:** Mexico and Venezuela have seen oil production fall since the 2000s. Brazil and Canada kept growing.

## Charts
![Energy consumption over time](images/energy_consumption.png)
*Average energy consumption by country, 1980–2019 (excluding oil and totals).*

![Surplus or deficit of energy production](images/surplus_deficit.png)
*Average surplus (+) or deficit (−) of production by energy type since 1980. Mexico and Brazil produce less coal and natural gas than they consume.*

*Charts from our project report.*

## How to run
Open `energy_analysis.Rmd` in RStudio, install the packages with `install.packages(c("readr", "dplyr", "ggplot2", "MASS"))`, and click **Knit**.
