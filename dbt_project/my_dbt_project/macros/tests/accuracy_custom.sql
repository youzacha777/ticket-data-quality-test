{% test accuracy_custom(model, column_name, bar_source_name, bar_table_name, bar_column) %}

SELECT *
FROM {{ model }} AS target
WHERE NOT EXISTS (
  SELECT 1
  FROM {{ source(bar_source_name, bar_table_name) }} AS bar_table
  WHERE target.{{ column_name }} = bar_table.{{ bar_column }}
)

{% endtest %}



