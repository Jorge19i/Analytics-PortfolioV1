# Where should Banamex open new branches in Mexico City? (Python)

**Course:** Data Analytics and AI Tools (minor) – Tecnológico de Monterrey (fall 2024)
**Type:** team project. Álvaro Camacho Molina (project lead), **Jorge Ibarra Cortés (data analyst)**, Nicolás Maury Pérez (programmer)
**Tools:** Python (`pandas`, `geopy`, `requests`), Google Maps Geocoding API, Google Colab

## Question
Banamex has lost market share to competitors. Using public data, where in Mexico City could new branches reach under-served customers?

## What the notebook does
`branch_location_analysis.ipynb` covers the data collection and preparation stage:
1. **Loads and profiles five public datasets:**
   - BBVA and Banamex branch locations;
   - INEGI 2020 census results by urban census block (AGEB);
   - census-block boundaries (GeoJSON);
   - Mexico City's Social Development Index (IDS) by neighbourhood.
2. **Measures branch coverage:** the geodesic distance (km) from every Banamex and BBVA branch to the nearest Banamex branch.
3. **Combines both banks** to spot areas where Banamex is far from its customers or competitors.
4. **Turns census blocks into neighbourhoods:** it takes one point from each block boundary and reverse-geocodes it with the Google Maps API. This links the census data to the neighbourhood-level IDS.

## Data pipeline
```mermaid
flowchart LR
  A[BBVA branches] --> D[Distance to the<br/>nearest Banamex branch]
  B[Banamex branches] --> D
  D --> E[Areas with weak<br/>Banamex coverage]
  F[INEGI 2020 census<br/>by AGEB] --> H[Census blocks<br/>matched to colonias]
  G[AGEB boundaries<br/>GeoJSON] --> H
  I[Google Maps<br/>reverse geocoding] --> H
  H --> J[Social Development<br/>Index by colonia]
  E --> K[Candidate locations<br/>for new branches]
  J --> K
```

## How to run
1. Install the packages: `pip install pandas openpyxl geopy requests`.
2. Put the public source files in a `data/` folder next to the notebook. They are not included here; the file names are in the notebook.
3. Set your own Google Maps API key as an environment variable before starting Jupyter: `export GOOGLE_MAPS_API_KEY=your_key`.
4. Run the notebook from top to bottom.
