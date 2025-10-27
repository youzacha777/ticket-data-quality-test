{% test validity_dates_before_valid_date(model, column_name, order_date_column, used_at_column) %}

SELECT
    *
FROM
    {{ model }}
WHERE
    {{ order_date_column }} > {{ column_name }}
    OR {{ used_at_column }} > {{ column_name }}

{% endtest %}


