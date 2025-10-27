
```
git-repository
└─ Ticket-ecommerce-pipeline
   ├─ airflow
   │  ├─ dags
   │  │  ├─ data_quality_dag.py
   │  │  └─ __pycache__
   │  │     ├─ data_quality_test.cpython-38.pyc
   │  │     └─ hello_airflow.cpython-38.pyc
   │  ├─ data
   │  │  └─ sales_data_test.csv
   │  ├─ docker-compose.yaml
   │  ├─ Dockerfile
   │  ├─ plugins
   │  └─ python
   │     └─ upload_data.py
   ├─ dbt_project
   │  ├─ .dbt
   │  │  ├─ .user.yml
   │  │  └─ profiles.yml
   │  ├─ docker-compose.yml
   │  ├─ Dockerfile
   │  ├─ logs
   │  │  └─ dbt.log
   │  └─ my_dbt_project
   │     ├─ analyses
   │     ├─ dbt_project.yml
   │     ├─ logs
   │     │  └─ dbt.log
   │     ├─ macros
   │     │  └─ tests
   │     │     ├─ accuracy_custom.sql
   │     │     ├─ not_null_custom.sql
   │     │     ├─ uniqueness_custom.sql
   │     │     ├─ update_custom.sql
   │     │     ├─ validity_dates_before_valid_date.sql
   │     │     ├─ validity_fraud.sql
   │     │     ├─ validity_not_future_date.sql
   │     │     └─ validity_used_at_after_order_date.sql
   │     ├─ models
   │     │  ├─ marts
   │     │  │  ├─ mart_valid_orders.sql
   │     │  │  └─ schema.yml
   │     │  └─ staging
   │     │     ├─ shcema.yml
   │     │     ├─ stg_orders.sql
   │     │     └─ stg_raw_data.sql
   │     ├─ README.md
   │     ├─ seeds
   │     ├─ snapshots
   │     ├─ target
   │     │  ├─ compiled
   │     │  │  └─ my_dbt_project
   │     │  │     └─ models
   │     │  │        ├─ final_sales_data.sql
   │     │  │        ├─ marts
   │     │  │        │  └─ mart_valid_orders.sql
   │     │  │        ├─ my_test_model.sql
   │     │  │        ├─ sample_model_a.sql
   │     │  │        ├─ sample_model_c.sql
   │     │  │        ├─ sample_model_u.sql
   │     │  │        ├─ sample_model_v.sql
   │     │  │        ├─ schema.yml
   │     │  │        │  ├─ not_null_sample_model_a_accuracy_score.sql
   │     │  │        │  ├─ not_null_sample_model_c_completeness_score.sql
   │     │  │        │  ├─ not_null_sample_model_u_uniqueness_score.sql
   │     │  │        │  └─ not_null_sample_model_v_validity_score.sql
   │     │  │        ├─ staging
   │     │  │        │  ├─ shcema.yml
   │     │  │        │  │  ├─ accuracy_check.sql
   │     │  │        │  │  ├─ completeness_attraction_not_null_check.sql
   │     │  │        │  │  ├─ completeness_barcode_not_null_check.sql
   │     │  │        │  │  ├─ completeness_channel_not_null_check.sql
   │     │  │        │  │  ├─ completeness_channel_payout_not_null_check.sql
   │     │  │        │  │  ├─ completeness_ch_fee_not_null_check.sql
   │     │  │        │  │  ├─ completeness_ch_order_id_not_null_check.sql
   │     │  │        │  │  ├─ completeness_name_not_null_check.sql
   │     │  │        │  │  ├─ completeness_net_not_null_check.sql
   │     │  │        │  │  ├─ completeness_order_date_not_null_check.sql
   │     │  │        │  │  ├─ completeness_order_id_not_null_check.sql
   │     │  │        │  │  ├─ completeness_order_status_not_null_check.sql
   │     │  │        │  │  ├─ completeness_phone_not_null_check.sql
   │     │  │        │  │  ├─ completeness_price_not_null_check.sql
   │     │  │        │  │  ├─ completeness_product_not_null_check.sql
   │     │  │        │  │  ├─ completeness_upload_date_not_null_check.sql
   │     │  │        │  │  ├─ completeness_usage_status_not_null_check.sql
   │     │  │        │  │  ├─ completeness_valid_date_not_null_check.sql
   │     │  │        │  │  ├─ completeness_wholesale_price_not_null_check.sql
   │     │  │        │  │  ├─ uniqueness_check.sql
   │     │  │        │  │  ├─ update_custom_check.sql
   │     │  │        │  │  ├─ validity_dates_before_valid_date.sql
   │     │  │        │  │  ├─ validity_dates_not_after_valid_date.sql
   │     │  │        │  │  ├─ validity_fraud_check.sql
   │     │  │        │  │  ├─ validity_not_future_date.sql
   │     │  │        │  │  ├─ validity_order_date_not_future.sql
   │     │  │        │  │  ├─ validity_used_at_after_order_date.sql
   │     │  │        │  │  └─ validity_used_at_not_earlier_than_order_date.sql
   │     │  │        │  ├─ stg_orders.sql
   │     │  │        │  └─ stg_raw_data.sql
   │     │  │        └─ test.sql
   │     │  ├─ graph.gpickle
   │     │  ├─ graph_summary.json
   │     │  ├─ manifest.json
   │     │  ├─ partial_parse.msgpack
   │     │  ├─ run
   │     │  │  └─ my_dbt_project
   │     │  │     └─ models
   │     │  │        ├─ final_sales_data.sql
   │     │  │        ├─ marts
   │     │  │        │  └─ mart_valid_orders.sql
   │     │  │        ├─ my_test_model.sql
   │     │  │        ├─ sample_model_a.sql
   │     │  │        ├─ sample_model_c.sql
   │     │  │        ├─ sample_model_u.sql
   │     │  │        ├─ sample_model_v.sql
   │     │  │        ├─ schema.yml
   │     │  │        │  ├─ not_null_sample_model_a_accuracy_score.sql
   │     │  │        │  ├─ not_null_sample_model_c_completeness_score.sql
   │     │  │        │  ├─ not_null_sample_model_u_uniqueness_score.sql
   │     │  │        │  └─ not_null_sample_model_v_validity_score.sql
   │     │  │        ├─ staging
   │     │  │        │  ├─ shcema.yml
   │     │  │        │  │  ├─ accuracy_check.sql
   │     │  │        │  │  ├─ completeness_attraction_not_null_check.sql
   │     │  │        │  │  ├─ completeness_barcode_not_null_check.sql
   │     │  │        │  │  ├─ completeness_channel_not_null_check.sql
   │     │  │        │  │  ├─ completeness_channel_payout_not_null_check.sql
   │     │  │        │  │  ├─ completeness_ch_fee_not_null_check.sql
   │     │  │        │  │  ├─ completeness_ch_order_id_not_null_check.sql
   │     │  │        │  │  ├─ completeness_name_not_null_check.sql
   │     │  │        │  │  ├─ completeness_net_not_null_check.sql
   │     │  │        │  │  ├─ completeness_order_date_not_null_check.sql
   │     │  │        │  │  ├─ completeness_order_id_not_null_check.sql
   │     │  │        │  │  ├─ completeness_order_status_not_null_check.sql
   │     │  │        │  │  ├─ completeness_phone_not_null_check.sql
   │     │  │        │  │  ├─ completeness_price_not_null_check.sql
   │     │  │        │  │  ├─ completeness_product_not_null_check.sql
   │     │  │        │  │  ├─ completeness_upload_date_not_null_check.sql
   │     │  │        │  │  ├─ completeness_usage_status_not_null_check.sql
   │     │  │        │  │  ├─ completeness_valid_date_not_null_check.sql
   │     │  │        │  │  ├─ completeness_wholesale_price_not_null_check.sql
   │     │  │        │  │  ├─ uniqueness_check.sql
   │     │  │        │  │  ├─ update_custom_check.sql
   │     │  │        │  │  ├─ validity_dates_before_valid_date.sql
   │     │  │        │  │  ├─ validity_dates_not_after_valid_date.sql
   │     │  │        │  │  ├─ validity_fraud_check.sql
   │     │  │        │  │  ├─ validity_not_future_date.sql
   │     │  │        │  │  ├─ validity_used_at_after_order_date.sql
   │     │  │        │  │  └─ validity_used_at_not_earlier_than_order_date.sql
   │     │  │        │  ├─ stg_orders.sql
   │     │  │        │  └─ stg_raw_data.sql
   │     │  │        └─ test.sql
   │     │  ├─ run_results.json
   │     │  └─ semantic_manifest.json
   │     └─ tests
   └─ module1.txt

```