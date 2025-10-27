from airflow import DAG
from airflow.operators.bash import BashOperator
from datetime import datetime

default_args = {
    'start_date': datetime(2025, 8, 8),
    'retries': 1,
}

with DAG(
    dag_id='dbt_full_pipeline',
    default_args=default_args,
    schedule_interval='@daily',
    catchup=False
) as dag:

    upload_csv = BashOperator(
        task_id='upload_csv_to_bigquery',
        bash_command='python /opt/airflow/python/upload_data.py',
    )

    dbt_debug = BashOperator(
        task_id='run_dbt_debug',
        bash_command=(
            'docker exec dbt-core dbt debug '
            '--project-dir /usr/app/my_dbt_project '
            '--profiles-dir /root/.dbt'
        ),
    )

    dbt_build_staging = BashOperator(
        task_id='run_dbt_build_staging',
        bash_command=(
            'docker exec dbt-core dbt build --select path:models/staging --full-refresh '
            '--project-dir /usr/app/my_dbt_project '
            '--profiles-dir /root/.dbt || true'
        ),
    )

    dbt_build_marts = BashOperator(
        task_id='run_dbt_build_marts',
        bash_command=(
            'docker exec dbt-core dbt build --select path:models/marts --full-refresh '
            '--project-dir /usr/app/my_dbt_project '
            '--profiles-dir /root/.dbt'
        ),
    )

    # 의존성 연결
    upload_csv >> dbt_debug >> dbt_build_staging >> dbt_build_marts
