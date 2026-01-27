# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "872e97b5-207d-421c-8846-4d8b23c80f2d",
# META       "default_lakehouse_name": "CEFA_Lakehouse",
# META       "default_lakehouse_workspace_id": "cf4d96eb-99fe-401a-942b-9078f654f7c2",
# META       "known_lakehouses": [
# META         {
# META           "id": "872e97b5-207d-421c-8846-4d8b23c80f2d"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

from pyspark.sql import functions as func
from pyspark.sql.types import StructType, StructField, LongType, StringType, IntegerType, TimestampType
from datetime import datetime
import time

lib_name = "etl_utils"
lib_version = "R 0.9.5"

def start_batch(process_name, stage_name, user_id="System", run_id="N/A"):
    table_name = "etl2.batches"
    start_time = time.time()
    
    # 1. Получаем новый ID (используем func.max)
    try:
        # spark подхватится из контекста ноутбука автоматически
        res = spark.read.table(table_name).select(func.max("sf_batch_id")).collect()
        current_max = res[0][0]
        new_id = (current_max if current_max is not None else 0) + 1
    except Exception as e:
        print(f"⚠️ Ошибка чтения {table_name}. Начинаем с 1. (Ошибка: {str(e)})")
        new_id = 1
    
    # 2. Описание схемы
    schema = StructType([
        StructField("sf_batch_id",     LongType(),      True),
        StructField("process_name",    StringType(),    True),
        StructField("stage_name",      StringType(),    True),
        StructField("batch_status",    IntegerType(),   True),
        StructField("dtm_start",       TimestampType(), True),
        StructField("sf_user_id",      StringType(),    True),
        StructField("pipeline_run_id", StringType(),    True)
    ])
    
    # 3. Данные
    data = [(int(new_id), str(process_name), str(stage_name), 0, datetime.now(), str(user_id), str(run_id))]
    
    # 4. Запись с coalesce(1) — наш стандарт для контроля мелких файлов
    df = spark.createDataFrame(data, schema=schema)
    df.coalesce(1).write.format("delta").mode("append").saveAsTable(table_name)
    
    duration = round(time.time() - start_time, 2)
    print(f"🚀 [{lib_name}] Батч {new_id} запущен. Запись заняла {duration} сек.")
    return new_id

def end_batch(batch_id, status=1):
    # Прямой SQL UPDATE для синхронизации в SQL Endpoint
    spark.sql(f"UPDATE etl2.batches SET batch_status = {int(status)} WHERE sf_batch_id = {int(batch_id)}")
    print(f"🏁 [{lib_name}] Батч {batch_id} закрыт (Статус: {status}).")

def test_connection():
    return f"🛠️ [{lib_name}] {lib_version} готова. Spark: {spark.version}"

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
