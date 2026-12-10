/*****************create table*********/
CREATE TABLE historical_temps (
    city VARCHAR(50) NOT NULL,
    report_date DATE NOT NULL,
    temperature_f NUMERIC(6,2),
    PRIMARY KEY (city, report_date)
);
/*
Import csv file into historical_temps
right click on historical_temo
	click import export.
	browse for weather.csv file (whereever you saved it)
	Encodeing = UTF8
select option tab in the import/export wizard
	Turn header on 
	delimiter  = ","
	Quote = "
Click ok to import
*/
/***********Check data******/
SELECT
    city,
    COUNT(*) AS total_records,
    MIN(report_date) AS start_date,
    MAX(report_date) AS end_date,
    COUNT(*) - COUNT(temperature_f) AS missing_temps
FROM historical_temps
GROUP BY city
ORDER BY city;
/************************ Year to date Avg *******************************/
SELECT
    city,
    report_date,
    temperature_f,
    ROUND(AVG(temperature_f) OVER (
        PARTITION BY city, EXTRACT(YEAR FROM report_date)
        ORDER BY report_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ), 2) AS ytd_avg
FROM historical_temps
ORDER BY city, report_date;
/************************ 6 day moving Avg *******************************/
SELECT
    city,
    report_date,
    temperature_f,
    ROUND(AVG(temperature_f) OVER (
        PARTITION BY city
        ORDER BY report_date
        ROWS BETWEEN 5 PRECEDING AND CURRENT ROW
    ), 2) AS six_day_avg
FROM historical_temps
ORDER BY city, report_date;
/************************ Combine both YTD and 6-day avd *******************************/
SELECT
    city,
    report_date,
    temperature_f,

    ROUND(AVG(temperature_f) OVER (
        PARTITION BY city, EXTRACT(YEAR FROM report_date)
        ORDER BY report_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ), 2) AS ytd_avg,

    ROUND(AVG(temperature_f) OVER (
        PARTITION BY city
        ORDER BY report_date
        ROWS BETWEEN 5 PRECEDING AND CURRENT ROW
    ), 2) AS six_day_avg

FROM historical_temps
ORDER BY city, report_date;
/*
After running the last query Export the result export as csv file
*/
