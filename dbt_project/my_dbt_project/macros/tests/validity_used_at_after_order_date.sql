{% test validity_used_at_after_order_date(model, column_name, order_date_column) %}

SELECT *
FROM {{ model }}
WHERE {{ column_name }} IS NOT NULL
  AND {{ column_name }} < {{ order_date_column }}

{% endtest %}



