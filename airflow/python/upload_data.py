from google.cloud import bigquery
import os
import datetime

# 1. GCP 인증 설정
os.environ["GOOGLE_APPLICATION_CREDENTIALS"] = "/opt/airflow/gcp-key.json"
client = bigquery.Client()

# 2. 파일 경로 설정
# today_str = datetime.datetime.today().strftime("%Y%m%d")

file_path = f"/opt/airflow/data//sales_data_test.csv"

# 3. BigQuery 테이블 정보
project_id = "tranquil-symbol-467609-a5"
dataset_id = "ticket_ecommerce_data"
table_name = "raw_data"
table_id = f"{project_id}.{dataset_id}.{table_name}"

# 4. 업로드 job 설정
job_config = bigquery.LoadJobConfig(
    source_format=bigquery.SourceFormat.CSV,
    skip_leading_rows=1,  # CSV 헤더 무시
    autodetect=True,      # 자동 스키마 감지
    write_disposition=bigquery.WriteDisposition.WRITE_APPEND  # 기존 데이터에 추가
)

# 5. 로컬 CSV 파일을 BigQuery로 업로드
with open(file_path, "rb") as source_file:
    load_job = client.load_table_from_file(source_file, table_id, job_config=job_config)

load_job.result()  # 업로드 완료까지 대기
print(f"✅ 로컬 파일 '{file_path}'을 BigQuery 테이블 '{table_id}'로 업로드 완료")