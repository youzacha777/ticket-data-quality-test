{% test validity_not_future_date(model, column_name) %}
SELECT *
FROM {{ model }}
WHERE {{ column_name }} > CURRENT_TIMESTAMP()
{% endtest %}

