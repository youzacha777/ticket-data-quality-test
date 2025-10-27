{% test validity_fraud(model, column_name, usage_status_column) %}

SELECT *
FROM {{ model }}
WHERE {{ column_name }} = '취소'
  AND {{ usage_status_column }} = '사용'

{% endtest %}
