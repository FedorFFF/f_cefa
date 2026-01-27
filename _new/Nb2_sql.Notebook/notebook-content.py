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

# Посмотрим, числится ли она в каталоге
display(spark.sql("SHOW TABLES IN lnd22"))
# Посмотрим список таблиц внутри ярлыка
# spark.sql("SHOW TABLES IN lnd22").show()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

%run ./etl_utils

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# 2. Печатаем "паспорт" для контроля релиза
print(test_connection())

# 3. Указываем параметры (их можно вынести в параметры ноутбука)
PROCESS_NAME = "фыва A0023_Daily_Sales"
STAGE_NAME   = "Load_to_Lakehouse"
USER         = "ФЫВА2 ADMIN"

# 4. ЗАПУСК БАТЧА
# Вызываем функцию из etl_utils и сохраняем ID
current_bid = start_batch(PROCESS_NAME, STAGE_NAME, user_id=USER)

try:
    print(f"🚀 Начинаю выполнение батча №{current_bid}...")
    
    # --- СЮДА ПИШИ СВОЙ ОСНОВНОЙ КОД ---
    # Пример: df = spark.read... -> df.write...
    # ----------------------------------
    
    # 5. УСПЕШНОЕ ЗАВЕРШЕНИЕ
    end_batch(current_bid, status=1)
    print("✅ Процесс успешно завершен.")

except Exception as e:
    # 6. ЗАВЕРШЕНИЕ С ОШИБКОЙ
    print(f"❌ ОШИБКА В ПРОЦЕССЕ: {str(e)}")
    end_batch(current_bid, status=2)
    
    # Пробрасываем ошибку дальше, чтобы Pipeline в Fabric пометил запуск как Failed
    raise e

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# MAGIC %%sql
# MAGIC SELECT * FROM etl2.batches ORDER BY dtm_start DESC
# MAGIC 
# MAGIC -- %%sql
# MAGIC -- CREATE SCHEMA IF NOT EXISTS etl2;
# MAGIC -- %%sql
# MAGIC -- CREATE TABLE etl2.batches (
# MAGIC --     sf_batch_id BIGINT,
# MAGIC --     process_name STRING,
# MAGIC --     stage_name STRING,
# MAGIC --     batch_status INT,
# MAGIC --     dtm_start TIMESTAMP,
# MAGIC --     sf_user_id STRING,
# MAGIC --     pipeline_run_id STRING
# MAGIC -- ) USING DELTA;

# METADATA ********************

# META {
# META   "language": "sparksql",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.sql("SELECT * FROM CEFA_Lakehouse.etl2.batches LIMIT 1000")
display(df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# 1. Путь к таблице ВНУТРИ Warehouse (оригинал)
# Используем ID, которые мы нашли ранее
wh_id = "fc4ffbd6-e649-4fb6-bcdd-b67682b89efb"
ws_id = "cf4d96eb-99fe-401a-942b-9078f654f7c2"
path_wh = f"abfss://{ws_id}@onelake.dfs.fabric.microsoft.com/{wh_id}/Tables/lnd2/a00"

# 2. Смотрим историю оригинала
print("--- ИСТОРИЯ В WAREHOUSE ---")
df_wh_history = spark.sql(f"DESCRIBE HISTORY delta.`{path_wh}`")
display(df_wh_history.select("version", "timestamp", "operation").orderBy("version", descending=True).limit(5))

# 3. Смотрим историю ярлыка
print("--- ИСТОРИЯ В LAKEHOUSE (ЯРЛЫК) ---")
# Здесь используем имя, как оно отображается в Explorer (например, sch2.a00)
df_lh_history = spark.sql("DESCRIBE HISTORY sch2.a00")
display(df_lh_history.select("version", "timestamp", "operation").orderBy("version", descending=True).limit(5))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import time

table_name = "sch2.a00" # или etl.batches

# 1. Проверка до обновления (то, что застряло в памяти Spark)
count_before = spark.table(table_name).count()
print(f"[{time.strftime('%H:%M:%S')}] Count ДО обновления: {count_before}")

# 2. Принудительный сброс кэша метаданных
print("Выполняю REFRESH TABLE...")
spark.sql(f"REFRESH TABLE {table_name}")

# 3. Проверка после обновления (Spark идет напрямую в OneLake)
count_after = spark.table(table_name).count()
print(f"[{time.strftime('%H:%M:%S')}] Count ПОСЛЕ обновления: {count_after}")

print(f"\nРазница: {count_after - count_before} новых записей подтянуто.")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import pandas as pd

# Получаем список всех таблиц в схеме etl (или lnd)
# Если хочешь проверить все схемы, убери фильтр
tables = spark.sql("SHOW TABLES IN etl").collect()

shortcut_list = []

for row in tables:
    table_name = row.tableName
    # Получаем детальную информацию о каждой таблице
    detail = spark.sql(f"DESCRIBE DETAIL etl.{table_name}").collect()[0]
    
    # В поле 'properties' или 'type' у ярлыков обычно есть пометка
    # Но самый верный способ — проверить путь (location)
    location = detail['location']
    
    # Если путь ведет НЕ в твой текущий Lakehouse — это Shortcut
    # (Сравниваем ID воркспейса или имя Lakehouse в пути)
    if "CEFA_Lakehouse.Lakehouse" not in location:
        shortcut_list.append({
            "Table Name": table_name,
            "Target Path": location,
            "Type": "Shortcut/External"
        })

if shortcut_list:
    df_shortcuts = pd.DataFrame(shortcut_list)
    display(df_shortcuts)
else:
    print("✅ Активных Shortcut-ов в этой схеме не обнаружено. Все таблицы — Managed.")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Только для ОДНОЙ таблицы, без циклов и сканирования
desc = spark.catalog.getTable("dbo.a1")
print(f"Таблица: {desc.name}")
print(f"Тип: {desc.tableType}") # Здесь будет MANAGED или EXTERNAL
print(f"Является внешней (Shortcut): {desc.isTemporary}")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import pandas as pd

# Получаем список таблиц именно из схемы dbo
tables = spark.catalog.listTables("dbo")
all_info = []

for t in tables:
    try:
        # 1. Базовые атрибуты из каталога
        t_type = t.tableType
        is_temp = t.isTemporary
        
        # 2. Расширенные атрибуты из метаданных (физика)
        detail = spark.sql(f"DESCRIBE DETAIL dbo.{t.name}").collect()[0]
        location = detail['location']
        props = detail['properties']
        
        # 3. Вытаскиваем конкретные флаги из словаря свойств, если они там есть
        is_autodiscovered = props.get('trident.autodiscovered.table', 'false')
        
        all_info.append({
            "Name": t.name,
            "TableType": t_type,
            "IsTemp": is_temp,
            "AutoDiscovered": is_autodiscovered,
            "Location": location
        })
    except Exception as e:
        all_info.append({"Name": t.name, "TableType": "ERROR", "Location": str(e)})

# Выводим красивую таблицу
df_dbo_report = pd.DataFrame(all_info)
display(df_dbo_report)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Посмотрим только то, что точно работает в твоем Spark
# df_tables = spark.sql("SHOW TABLE EXTENDED IN dbo LIKE 'a1'") # ok
# df_tables = spark.sql("SHOW TABLE EXTENDED IN dbo ")
df_tables = spark.sql("SHOW TABLES  IN dbo ")
display(df_tables)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import pandas as pd

# 1. Получаем список всех схем (используем универсальный метод)
schemas_df = spark.sql("SHOW DATABASES")
schemas = [row[0] for row in schemas_df.collect()]

all_data = []

for schema in schemas:
    try:
        tables = spark.sql(f"SHOW TABLES IN {schema}").collect()
        for row in tables:
            t_name = row.tableName
            full_name = f"{schema}.{t_name}"
            
            try:
                # Читаем детали напрямую из каталога
                desc = spark.catalog.getTable(full_name)
                
                # Читаем расширенные свойства через DESCRIBE DETAIL
                detail = spark.sql(f"DESCRIBE DETAIL {full_name}").collect()[0]
                
                all_data.append({
                    "Schema": schema,
                    "Table": t_name,
                    "IsExternal": desc.isExternal,  # True = Shortcut/External, False = Managed
                    "TableType": desc.tableType,     # MANAGED или EXTERNAL
                    "Provider": detail['format'],    # Обычно delta
                    "Location": detail['location']   # Физический адрес
                })
            except Exception as e:
                all_data.append({
                    "Schema": schema, "Table": t_name, "IsExternal": "ERROR", 
                    "TableType": "ERROR", "Provider": "ERROR", "Location": str(e)
                })
    except Exception as e:
        print(f"Ошибка в схеме {schema}: {e}")

df_raw = pd.DataFrame(all_data)

# Группировка для быстрого понимания ситуации
summary = df_raw.groupby(["TableType", "IsExternal"]).size().reset_index(name="Count")

print("--- СВОДКА ИЗ МЕТАДАННЫХ ---")
display(summary)

print("\n--- СЫРЫЕ ДАННЫЕ ПО ВСЕМ ТАБЛИЦАМ ---")
display(df_raw)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Переименовываем lnd в lnd_old
#mssparkutils.fs.mv("Tables/lnd", "Tables/lnd_old")
#print("Папка lnd переименована в lnd_old")
# 1. Создаем НОВУЮ чистую папку lnd (теперь вы её полноправный владелец)
# mssparkutils.fs.mkdirs("Tables/lnd")

# # 2. Копируем все старые данные из lnd_old в новую lnd
# # Это восстановит все ваши таблицы (vmax, dock_spec и т.д.)
# mssparkutils.fs.cp("Tables/lnd_old", "Tables/lnd", True)

# print("Все данные перенесены в новую папку lnd с чистыми правами!")
# Создаем данные для теста
test_data = [("test_1", 100), ("test_2", 200)]
df_a1 = spark.createDataFrame(test_data, ["test_name", "test_value"])

# Записываем физически в схему dbo
# Это создаст Managed таблицу в твоем Lakehouse
df_a1.write.format("delta").mode("overwrite").saveAsTable("dbo.a1")

print("✅ Таблица dbo.a1 успешно создана. Проверяй иконку в списке Tables!")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Путь к папке lnd в OneLake
path = "Tables/lnd"

try:
    # Пытаемся получить статус папки
    status = mssparkutils.fs.ls(path)
    print(f"Папка {path} видна. Содержимое:")
    for file in status:
        print(f" - {file.name}")
except Exception as e:
    print(f"Ошибка доступа к папке: {e}")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Создаем одну строку для проверки
test_data = [("Access Granted",)]
test_df = spark.createDataFrame(test_data, ["Status"])

# Пытаемся записать в новую папку lnd
try:
    test_df.write.mode("overwrite").format("delta").saveAsTable("lnd.test_check")
    print("✅ УСПЕХ: Пустая таблица записана в lnd! Блокировка 403 снята.")
except Exception as e:
    print(f"❌ ОШИБКА: Запись всё еще блокируется: {e}")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql import functions as F
from pyspark.sql.window import Window

# 1. Читаем данные (те, что мы скопировали из lnd_old)
df = spark.read.table("lnd.mdfr_docket")

# 2. Генерируем ID (1, 2, 3...)
# Мы используем Row Number, чтобы создать уникальные ключи для связи
windowSpec = Window.orderBy(F.monotonically_increasing_id())
df_with_ids = df.withColumn("sf_batch_id", F.row_number().over(windowSpec))

# 3. Сохраняем поверх в lnd (теперь без ошибок!)
df_with_ids.write.mode("overwrite").format("delta").saveAsTable("lnd.mdfr_docket")

print("🚀 ТАБЛИЦА ОБНОВЛЕНА! Данные с sf_batch_id теперь на месте.")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
