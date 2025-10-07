SELECT
  subregion1_name AS state,
  SUM(cumulative_confirmed) AS total_confirmed_cases
FROM
  `bigquery-public-data.covid19_open_data.covid19_open_data`
WHERE
  country_code = 'US' AND
  date = '2020-06-10' AND
  subregion1_name IS NOT NULL
GROUP BY 1
HAVING total_confirmed_cases > 1500
ORDER BY total_confirmed_cases DESC
