* ARIMA forecasts for value added in mining and chemicals (INEGI, 1993Q1-2024Q3)

clear all
capture mkdir "output"

import excel "data/DatosMinQuim.xlsx", sheet("Hoja1") firstrow clear
format date %tq
tsset date, quarterly

pergram VAMinero
pac VAMinero
pergram VAquimico
pac VAquimico

tsappend, add(5)

* Mining
arima VAMinero, arima(2,1,2)
predict VAMinEst, y
predict VAMinProj, y dynamic(tq(2024q4))
twoway (line VAMinero date) (line VAMinProj date)
graph export "output/mining_forecast.png", replace

* Chemicals
arima VAquimico, arima(1,1,2)
predict VAQuimEst, y
predict VAQuimProj, y dynamic(tq(2024q4))
twoway (line VAquimico date) (line VAQuimProj date)
graph export "output/chemicals_forecast.png", replace

* Mining output vs prices (log-log, slope = elasticity)
gen ln_min  = ln(VAMinero)
gen ln_Pmin = ln(P_Mineria)
reg ln_min ln_Pmin
