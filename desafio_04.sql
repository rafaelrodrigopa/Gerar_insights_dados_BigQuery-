WITH italy_april AS (
  SELECT
    SUM(cumulative_confirmed) AS total_confirmed_cases,
    SUM(cumulative_deceased) AS total_deaths
  FROM
    `bigquery-public-data.covid19_open_data.covid19_open_data`
  WHERE
    country_name = 'Italy'
    AND date BETWEEN '2020-04-01' AND '2020-04-30'
)

SELECT
  total_confirmed_cases,
  total_deaths,
  (total_deaths / total_confirmed_cases) * 100 AS case_fatality_ratio
FROM
  italy_april;
