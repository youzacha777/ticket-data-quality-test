{% test update_custom(model, column_name, order_status_column, usage_status_column, order_id_column) %}

WITH update_data AS (
  SELECT
    *,
    COUNT(*) OVER(PARTITION BY {{ column_name }}, {{ order_id_column }}) AS duplicate_count
  FROM
    {{ model }}
)

SELECT
  num, order_id, channel, ch_order_id, barcodes, attraction, product, price, ch_fee,
  channel_payout, wholesale_price, net, order_date, used_at, valid_date,
  name, phone, order_status, usage_status, agent, memo, upload_date
FROM
  update_data
WHERE
  duplicate_count > 1
  AND (
    (
      {{ order_status_column }} = '예약완료' AND {{ usage_status_column }} = '사용'
    )
    OR
    (
      {{ order_status_column }} = '취소' AND {{ usage_status_column }} = '미사용'
    )
  )

{% endtest %}