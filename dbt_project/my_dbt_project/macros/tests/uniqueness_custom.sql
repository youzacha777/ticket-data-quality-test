{% test uniqueness_custom(model, column_name, raw_model, order_status_column, usage_status_column) %}

WITH barcode_duplicates AS (
    SELECT
      *,
      COUNT(*) OVER(PARTITION BY {{ column_name }}, {{ order_status_column }}, {{ usage_status_column }}) AS duplicate_count
    FROM {{ ref(raw_model) }}
)

SELECT
    *
FROM barcode_duplicates
WHERE duplicate_count > 1

{% endtest %}

