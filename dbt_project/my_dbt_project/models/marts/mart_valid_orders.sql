-- mart_valid_orders_optimized.sql

WITH raw_data AS (
  SELECT *
  FROM {{ ref('stg_raw_data') }}
),

failed_barcodes AS (
  -- 모든 실패 행의 바코드만 모음 (update_custom_check 제외)
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_attraction_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_barcode_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_ch_fee_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_ch_order_id_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_channel_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_channel_payout_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_name_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_net_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_order_date_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_order_id_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_order_status_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_phone_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_price_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_product_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_upload_date_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_usage_status_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_valid_date_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.completeness_wholesale_price_not_null_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.uniqueness_check`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.validity_dates_before_valid_date`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.validity_not_future_date`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.validity_used_at_after_order_date`
  UNION DISTINCT
  SELECT barcodes FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.validity_fraud_check`
),

update_rows AS (
  SELECT *
  FROM `tranquil-symbol-467609-a5.test_dbt_test__audit.update_custom_check`
),

-- raw_data 중 update_custom_check에 해당하는 바코드는 제거
filtered_raw_data AS (
  SELECT rd.*
  FROM raw_data rd
  LEFT JOIN failed_barcodes fb
    ON rd.barcodes = fb.barcodes
  WHERE fb.barcodes IS NULL
    AND rd.barcodes NOT IN (SELECT barcodes FROM update_rows)
)

-- 최종: 테스트 통과 데이터 + update_custom_check로 덮어쓴 행들
SELECT * FROM filtered_raw_data
UNION ALL
SELECT * FROM update_rows
