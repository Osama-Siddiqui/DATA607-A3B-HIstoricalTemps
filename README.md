# DATA 607 – Assignment 3B - Historical Tempretures

This assignment uses historical daily temperature data from Open-Meteo for New York City, Chicago and Boston from January 2024 through December 2025. The original CSV files were imported into R, combined and exported as weather.csv. PostgreSQL window functions were used to calculate the year-to-date average and six-day moving average for each city.

To reproduce the SQL results, create the historical_temps table using the provided SQL script, import weather.csv through pgAdmin with the header option enabled, execute the combined window function query and download the query results as weather_results.csv. The Quarto document imports the data directly from GitHub and uses the tidyverse package for analysis and visualization. A local database connection is not required to render the report.
