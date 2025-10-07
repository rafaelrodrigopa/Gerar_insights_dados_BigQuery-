WITH count_states AS (
SELECT
  country_name,
  subregion1_name,
  SUM(cumulative_deceased) AS sum_deceased
FROM
  `bigquery-public-data.covid19_open_data.covid19_open_data`
  WHERE country_name = 'United States of America' AND
  subregion1_name IS NOT NULL AND
  date = '2020-06-10'
GROUP BY 1,2
HAVING sum_deceased > 150
)

SELECT 
  COUNT(DISTINCT subregion1_name) AS count_of_states
FROM 
count_states
