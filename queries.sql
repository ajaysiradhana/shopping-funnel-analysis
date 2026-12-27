-- 1. Overall funnel
WITH steps AS (
  SELECT user_pseudo_id,
    MIN(IF(event_name = 'session_start', event_timestamp, NULL)) AS t1,
    MIN(IF(event_name = 'view_item', event_timestamp, NULL)) AS t2,
    MIN(IF(event_name = 'add_to_cart', event_timestamp, NULL)) AS t3,
    MIN(IF(event_name = 'begin_checkout', event_timestamp, NULL)) AS t4,
    MIN(IF(event_name = 'purchase', event_timestamp, NULL)) AS t5
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
)
SELECT
  COUNTIF(t1 IS NOT NULL) AS visited,
  COUNTIF(t2 >= t1) AS viewed,
  COUNTIF(t2 >= t1 AND t3 >= t2) AS added_to_cart,
  COUNTIF(t2 >= t1 AND t3 >= t2 AND t4 >= t3) AS checkout,
  COUNTIF(t2 >= t1 AND t3 >= t2 AND t4 >= t3 AND t5 >= t4) AS purchased
FROM steps;

-- 2. View-to-cart rate by device
WITH steps AS (
  SELECT user_pseudo_id, ANY_VALUE(device.category) AS device,
    MIN(IF(event_name = 'session_start', event_timestamp, NULL)) AS t1,
    MIN(IF(event_name = 'view_item', event_timestamp, NULL)) AS t2,
    MIN(IF(event_name = 'add_to_cart', event_timestamp, NULL)) AS t3
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
)
SELECT device,
  COUNTIF(t2 >= t1) AS viewed,
  COUNTIF(t2 >= t1 AND t3 >= t2) AS added_to_cart,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(t2 >= t1 AND t3 >= t2), COUNTIF(t2 >= t1)), 1) AS cart_rate
FROM steps
GROUP BY device
ORDER BY viewed DESC;

-- 3. View-to-cart rate by source
WITH steps AS (
  SELECT user_pseudo_id, ANY_VALUE(traffic_source.medium) AS source,
    MIN(IF(event_name = 'session_start', event_timestamp, NULL)) AS t1,
    MIN(IF(event_name = 'view_item', event_timestamp, NULL)) AS t2,
    MIN(IF(event_name = 'add_to_cart', event_timestamp, NULL)) AS t3
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
)
SELECT source,
  COUNTIF(t2 >= t1) AS viewed,
  COUNTIF(t2 >= t1 AND t3 >= t2) AS added_to_cart,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(t2 >= t1 AND t3 >= t2), COUNTIF(t2 >= t1)), 1) AS cart_rate
FROM steps
GROUP BY source
ORDER BY viewed DESC;

-- 4. View-to-cart rate by country
WITH steps AS (
  SELECT user_pseudo_id, ANY_VALUE(geo.country) AS country,
    MIN(IF(event_name = 'session_start', event_timestamp, NULL)) AS t1,
    MIN(IF(event_name = 'view_item', event_timestamp, NULL)) AS t2,
    MIN(IF(event_name = 'add_to_cart', event_timestamp, NULL)) AS t3
  FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
  GROUP BY user_pseudo_id
)
SELECT country,
  COUNTIF(t2 >= t1) AS viewed,
  COUNTIF(t2 >= t1 AND t3 >= t2) AS added_to_cart,
  ROUND(100 * SAFE_DIVIDE(COUNTIF(t2 >= t1 AND t3 >= t2), COUNTIF(t2 >= t1)), 1) AS cart_rate
FROM steps
GROUP BY country
HAVING viewed >= 1000
ORDER BY viewed DESC;
