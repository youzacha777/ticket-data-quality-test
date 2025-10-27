-- models/staging/stg_raw_data.sql

SELECT
  num,
  order_id,
  channel,
  ch_order_id,
  barcodes,
  attraction,
  product,
  price,
  ch_fee,
  channel_payout,
  wholesale_price,
  net,
  order_date,
  used_at,
  TIMESTAMP(DATETIME(valid_date, '23:59:59')) AS valid_date,
  name,
  phone,
  order_status,
  usage_status,
  agent,
  memo,
  upload_date
FROM {{ source('tables', 'raw_data') }}
