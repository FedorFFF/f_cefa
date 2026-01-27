# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "d5c2ab53-a721-42c1-8b28-07f0079cf878",
# META       "default_lakehouse_name": "Alake",
# META       "default_lakehouse_workspace_id": "7dd85790-2e04-4e40-90a7-f20f50640ed8",
# META       "known_lakehouses": [
# META         {
# META           "id": "d5c2ab53-a721-42c1-8b28-07f0079cf878"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# Проверяем, есть ли кешированные DataFrame
spark.catalog.clearCache()


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.types import *
    
# Create the schema for the table
orderSchema = StructType([
    StructField("SalesOrderNumber", StringType()),
    StructField("SalesOrderLineNumber", IntegerType()),
    StructField("OrderDate", DateType()),
    StructField("CustomerName", StringType()),
    StructField("Email", StringType()),
    StructField("Item", StringType()),
    StructField("Quantity", IntegerType()),
    StructField("UnitPrice", FloatType()),
    StructField("Tax", FloatType())
    ])
    
# Import all files from bronze folder of lakehouse
df = spark.read.format("csv").option("header", "false").schema(orderSchema).load("Files/bronze/*.csv")
    
# Display the first 10 rows of the dataframe to preview your data
# display(df.head(10))
display(df.limit(10))


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.functions import when, lit, col, current_timestamp, input_file_name
    
# Add columns IsFlagged, CreatedTS and ModifiedTS
df = df.withColumn("FileName", input_file_name()) \
    .withColumn("IsFlagged", when(col("OrderDate") < '2019-08-01',True).otherwise(False)) \
    .withColumn("CreatedTS", current_timestamp()).withColumn("ModifiedTS", current_timestamp())
    
# Update CustomerName to "Unknown" if CustomerName null or empty
df = df.withColumn("CustomerName", when((col("CustomerName").isNull() | (col("CustomerName")=="")),lit("Unknown")).otherwise(col("CustomerName")))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Список SalesOrderNumber, которые хотим проверить
so_list = ["SO43701", "SO43704", "SO43705"]

# Фильтруем DataFrame по этим номерам
df_check = df.filter(df.SalesOrderNumber.isin(so_list))

# Показать 3 строки
df_check.show(truncate=False)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(df.limit(10))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Define the schema for the sales_silver table
    
from pyspark.sql.types import *
from delta.tables import *
# .location("Tables/sales_silver") ключевой момент, чтобы forPath заработал.
spark.sql("CREATE SCHEMA IF NOT EXISTS sales")

DeltaTable.createIfNotExists(spark) \
    .tableName("sales.sales_silver") \
    .addColumn("SalesOrderNumber", StringType()) \
    .addColumn("SalesOrderLineNumber", IntegerType()) \
    .addColumn("OrderDate", DateType()) \
    .addColumn("CustomerName", StringType()) \
    .addColumn("Email", StringType()) \
    .addColumn("Item", StringType()) \
    .addColumn("Quantity", IntegerType()) \
    .addColumn("UnitPrice", FloatType()) \
    .addColumn("Tax", FloatType()) \
    .addColumn("FileName", StringType()) \
    .addColumn("IsFlagged", BooleanType()) \
    .addColumn("CreatedTS", DateType()) \
    .addColumn("ModifiedTS", DateType()) \
    .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# MARKDOWN ********************


# CELL ********************

# Удаляем старую таблицу из catalog, если она есть
# spark.sql("DROP TABLE IF EXISTS sales.sales_silver")


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# 4️⃣ Создаём Delta таблицу с правильным location
# -------------------------------
# Создаём Delta таблицу с location
DeltaTable.createIfNotExists(spark)\
    .tableName("sales.sales_silver")\
    .location("Tables/sales_silver")\
    .addColumn("SalesOrderNumber", StringType())\
    .addColumn("SalesOrderLineNumber", IntegerType())\
    .addColumn("OrderDate", DateType())\
    .addColumn("CustomerName", StringType())\
    .addColumn("Email", StringType())\
    .addColumn("Item", StringType())\
    .addColumn("Quantity", IntegerType())\
    .addColumn("UnitPrice", FloatType())\
    .addColumn("Tax", FloatType())\
    .addColumn("FileName", StringType())\
    .addColumn("IsFlagged", BooleanType())\
    .addColumn("CreatedTS", DateType())\
    .addColumn("ModifiedTS", DateType())\
    .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.utils import AnalysisException

try:
    deltaTable = DeltaTable.forName(spark, "sales.sales_silver")
    print("Delta table exists!")
except AnalysisException as e:
    print("Delta table does not exist:", e)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.types import *
from pyspark.sql import SparkSession

spark = SparkSession.builder.getOrCreate()

# Дроп старой таблицы, если есть
spark.sql("DROP TABLE IF EXISTS sales.sales_silver")

# Создаём схему
spark.sql("CREATE SCHEMA IF NOT EXISTS sales")

# Создаём Delta таблицу без location (Fabric создаст её в default storage)
DeltaTable.createIfNotExists(spark)\
    .tableName("sales.sales_silver")\
    .addColumn("SalesOrderNumber", StringType())\
    .addColumn("SalesOrderLineNumber", IntegerType())\
    .addColumn("OrderDate", DateType())\
    .addColumn("CustomerName", StringType())\
    .addColumn("Email", StringType())\
    .addColumn("Item", StringType())\
    .addColumn("Quantity", IntegerType())\
    .addColumn("UnitPrice", FloatType())\
    .addColumn("Tax", FloatType())\
    .addColumn("FileName", StringType())\
    .addColumn("IsFlagged", BooleanType())\
    .addColumn("CreatedTS", DateType())\
    .addColumn("ModifiedTS", DateType())\
    .execute()


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Update existing records and insert new ones based on a condition defined by the columns SalesOrderNumber, OrderDate, CustomerName, and Item.
from delta.tables import *
# deltaTable = DeltaTable.forPath(spark, 'Tables/sales_silver')
# deltaTable = DeltaTable.forName(spark, 'Tables/sales_silver') - дает ошибку 
deltaTable = DeltaTable.forName(spark, "sales.sales_silver") # по имени без пути

dfUpdates = df
    
deltaTable.alias('silver') \
  .merge(
    dfUpdates.alias('updates'),
    'silver.SalesOrderNumber = updates.SalesOrderNumber and silver.OrderDate = updates.OrderDate and silver.CustomerName = updates.CustomerName and silver.Item = updates.Item'
  ) \
   .whenMatchedUpdate(set =
    {
          
    }
  ) \
 .whenNotMatchedInsert(values =
    {
      "SalesOrderNumber": "updates.SalesOrderNumber",
      "SalesOrderLineNumber": "updates.SalesOrderLineNumber",
      "OrderDate": "updates.OrderDate",
      "CustomerName": "updates.CustomerName",
      "Email": "updates.Email",
      "Item": "updates.Item",
      "Quantity": "updates.Quantity",
      "UnitPrice": "updates.UnitPrice",
      "Tax": "updates.Tax",
      "FileName": "updates.FileName",
      "IsFlagged": "updates.IsFlagged",
      "CreatedTS": "updates.CreatedTS",
      "ModifiedTS": "updates.ModifiedTS"
    }
  ) \
  .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Merge 2 !!
from delta.tables import *

# Получаем DeltaTable по имени
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

# dfUpdates — это DataFrame с обновлёнными данными
dfUpdates = df

# Выполняем MERGE
deltaTable.alias("silver") \
    .merge(
        dfUpdates.alias("updates"),
        """
        silver.SalesOrderNumber = updates.SalesOrderNumber
        AND silver.OrderDate = updates.OrderDate
        AND silver.CustomerName = updates.CustomerName
        AND silver.Item = updates.Item
        """
    ) \
    .whenMatchedUpdate(
        condition="""
        NOT (silver.UnitPrice <=> updates.UnitPrice)
        OR NOT (silver.Tax <=> updates.Tax)
        """,
        set={
            "UnitPrice": "updates.UnitPrice",
            "Tax": "updates.Tax"
        }
    ) \
    .whenNotMatchedInsert(values={
        "SalesOrderNumber": "updates.SalesOrderNumber",
        "SalesOrderLineNumber": "updates.SalesOrderLineNumber",
        "OrderDate": "updates.OrderDate",
        "CustomerName": "updates.CustomerName",
        "Email": "updates.Email",
        "Item": "updates.Item",
        "Quantity": "updates.Quantity",
        "UnitPrice": "updates.UnitPrice",
        "Tax": "updates.Tax",
        "FileName": "updates.FileName",
        "IsFlagged": "updates.IsFlagged",
        "CreatedTS": "updates.CreatedTS",
        "ModifiedTS": "updates.ModifiedTS"
    }) \
    .execute()


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# DeltaTable.forPath(spark, "Tables/sales_silver")
# df.limit(0).write.format("delta").mode("append").save("Tables/sales_silver")
# deltaTable = DeltaTable.forPath(spark, "Tables/sales_silver")
# display(dbutils.fs.ls("Tables/sales_silver"))
# display(spark.read.format("delta").load("Tables/sales_silver"))
# df_silver = spark.read.format("delta").load("Tables/sales_silver") # не пашет
df_silver = DeltaTable.forName(spark, "sales.sales_silver").toDF()
print("Number of rows:", df_silver.count())







# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# MAGIC %%sql
# MAGIC SELECT COUNT(*) FROM sales.sales_silver;
# MAGIC 
# MAGIC -- SHOW TABLES
# MAGIC -- SELECT COUNT(*) FROM sales_silver;
# MAGIC -- SELECT COUNT(*) FROM dbo.sales_silver;
# MAGIC -- SELECT COUNT(*) FROM sales_silver.sales_silver;
# MAGIC -- or, if that fails:
# MAGIC --SELECT COUNT(*) FROM dbo.sales_silver;
# MAGIC 


# METADATA ********************

# META {
# META   "language": "sparksql",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.functions import col

# Подключаем DeltaTable через имя в catalog
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

# Получаем историю
history_df = deltaTable.history()  # последние 30 коммитов

# Выводим в читаемом виде нужные колонки
history_df.select(
    "version", 
    "timestamp", 
    "userName", 
    "operation",
    col("operationParameters")["predicate"].alias("predicate"),
    col("operationParameters")["isBlindAppend"].alias("isBlindAppend")
).orderBy("version", ascending=False).show(truncate=False)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.functions import col

# 1️⃣ Подключаем таблицу через catalog
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

# 2️⃣ Получаем историю (по умолчанию последние 30 коммитов)
history_df = deltaTable.history()

# 3️⃣ Выводим читаемую таблицу с основными колонками и количеством изменённых строк
history_df.select(
    "version",
    "timestamp",
    "userName",
    "operation",
    col("operationParameters")["predicate"].alias("predicate"),
    col("operationParameters")["isBlindAppend"].alias("isBlindAppend"),
    col("operationMetrics")["numTargetRowsInserted"].alias("inserted"),
    col("operationMetrics")["numTargetRowsUpdated"].alias("updated"),
    col("operationMetrics")["numTargetRowsCopied"].alias("copied"),
).orderBy("version", ascending=False).show(truncate=False)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.functions import col

# Подключаем таблицу по имени в catalog
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

# Получаем историю всех версий (по умолчанию 30 последних, можно больше)
history_df = deltaTable.history(1000)

# Выбираем нужные колонки и конвертируем строки в числа
history_df.select(
    "version",
    "timestamp",
    "userName",
    "operation",
    col("operationMetrics")["numInserted"].cast("int").alias("inserted"),
    col("operationMetrics")["numUpdated"].cast("int").alias("updated"),
    col("operationMetrics")["numCopied"].cast("int").alias("copied")
).orderBy("version").show(truncate=False)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.functions import col, explode, lit

# 1️⃣ Подключаем таблицу
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

# 2️⃣ Получаем историю операций
history_df = deltaTable.history(10)  # последние 10 операций

# 3️⃣ Находим последнюю MERGE операцию
last_merge = history_df.filter(col("operation") == "MERGE").orderBy(col("version").desc()).first()

if last_merge is not None:
    print(f"Последний MERGE: version={last_merge['version']}, timestamp={last_merge['timestamp']}")

    # 4️⃣ Если есть вставленные/обновленные/скопированные строки (inserted, updated, copied)
    for col_name in ["inserted", "updated", "copied"]:
        if col_name in last_merge and last_merge[col_name] is not None:
            print(f"{col_name.capitalize()} rows: {last_merge[col_name]}")
        else:
            print(f"{col_name.capitalize()} rows: 0")
else:
    print("MERGE операций не найдено")


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.functions import col, expr

# 1️⃣ Подключаем таблицу по имени в catalog
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

# 2️⃣ Получаем последнюю MERGE версию
history_df = deltaTable.history(10).orderBy(col("version").desc())
last_merge = history_df.filter(col("operation") == "MERGE").first()
last_version = last_merge["version"]
prev_version = last_version - 1

# 3️⃣ Загружаем snapshot таблицы до MERGE и текущий
silver_before = spark.read.format("delta").option("versionAsOf", prev_version).table("sales.sales_silver")
silver_after  = deltaTable.toDF()

keys = ["SalesOrderNumber", "OrderDate", "CustomerName", "Item"]

# 4️⃣ Найти обновлённые строки
# Объединяем таблицы по ключам и строим условие: хотя бы одна колонка отличается или одна NULL/не NULL
non_key_cols = [c for c in silver_after.columns if c not in keys]

cond = " OR ".join([f"c.`{c}` <> p.`{c}` OR (c.`{c}` IS NULL AND p.`{c}` IS NOT NULL) OR (c.`{c}` IS NOT NULL AND p.`{c}` IS NULL)" for c in non_key_cols])

updated_rows = silver_after.alias("c").join(
    silver_before.alias("p"),
    on=keys,
    how="inner"
).filter(expr(cond))

print("Updated rows:", updated_rows.count())
updated_rows.show(truncate=False)

# 5️⃣ Вставленные строки
inserted_rows = silver_after.join(silver_before, on=keys, how="left_anti")
print("Inserted rows:", inserted_rows.count())
inserted_rows.show(truncate=False)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.functions import expr, col

# 1️⃣ Подключаем таблицу по имени в каталоге
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

# 2️⃣ Получаем историю
history_df = deltaTable.history(10)  # последние 10 операций
history_df.show(truncate=False)

# 3️⃣ Последняя MERGE версия
last_merge_row = history_df.filter(col("operation") == "MERGE") \
                           .orderBy(col("version").desc()) \
                           .first()
last_version = last_merge_row["version"]

# 4️⃣ Считаем предыдущую версию (до последнего MERGE)
prev_version = last_version - 1
silver_before = spark.read.format("delta").option("versionAsOf", prev_version).table("sales.sales_silver")
silver_after  = deltaTable.toDF()

# 5️⃣ Определяем ключи и все остальные колонки
keys = ["SalesOrderNumber","OrderDate","CustomerName","Item"]
value_cols = [c for c in silver_after.columns if c not in keys]

# 6️⃣ Вставленные строки (Insert)
inserted = silver_after.join(silver_before, on=keys, how="left_anti")
print("Inserted rows:", inserted.count())
inserted.show(truncate=False)

# 7️⃣ Обновлённые строки (Update) — NULL-safe
updated = silver_after.alias("a").join(silver_before.alias("b"), on=keys, how="inner")
update_expr = " OR ".join([f"NOT (a.{c} <=> b.{c})" for c in value_cols])
updated = updated.filter(expr(update_expr))
print("Updated rows:", updated.count())
updated.show(truncate=False)

# 8️⃣ Удалённые строки (Delete)
deleted = silver_before.join(silver_after, on=keys, how="left_anti")
print("Deleted rows:", deleted.count())
deleted.show(truncate=False)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.functions import col

# Подключаем таблицу
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")
df_silver = deltaTable.toDF()

# Смотрим только строки, обновлённые в последнем MERGE
last_merge_time = "2026-01-01 18:40:20"  # timestamp последнего MERGE из history
updated_rows = df_silver.filter(col("ModifiedTS") >= last_merge_time)

print("Updated rows:")
updated_rows.show(truncate=False)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.utils import AnalysisException

# Подключаем таблицу по имени в catalog
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

# Узнаем последние версии из истории
history_df = deltaTable.history(10)
history_df.select("version", "operation", "timestamp").show(truncate=False)

# Попробуем загрузить каждую версию
for v in [0, 1, 2]:
    try:
        df_v = spark.read.format("delta") \
            .option("versionAsOf", v) \
            .table("sales.sales_silver")  # или load("Tables/sales_silver") если путь есть
        print(f"Version {v} loaded successfully, rows = {df_v.count()}")
    except AnalysisException as e:
        print(f"Version {v} NOT available: {e}")


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# df_silver = spark.read.format("delta").load("Tables/sales_silver")
# Сортируем по ModifiedTS по убыванию и берём 20 записей
# df_silver.orderBy(df_silver["ModifiedTS"].desc()).show(20, truncate=False)

df_silver.select(
    "SalesOrderNumber", "OrderDate", "CustomerName", "Item",
    "Quantity", "UnitPrice", "Tax", "CreatedTS", "ModifiedTS"
).orderBy("ModifiedTS", ascending=False).show(20, truncate=False)



# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# df_silver.orderBy("CreatedTS", ascending=False).show(20, truncate=False)
df_silver = spark.read.format("delta").load("Tables/sales_silver")
print("Number of rows:", df_silver.count())


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable

# Получаем DeltaTable через имя в catalog
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

# Получаем историю изменений
history_df = deltaTable.history()  # по умолчанию последние 30 коммитов

# Посмотреть весь DataFrame
history_df.show(truncate=False)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.functions import col, lit, when
# deltaTable = DeltaTable.forPath(spark, "Tables/sales_silver")
deltaTable = DeltaTable.forName(spark, "sales.sales_silver")

history_df = deltaTable.history()
last_version = history_df.select("version").orderBy(col("version").desc()).first()[0]
prev_version = last_version - 1
silver_before = spark.read.format("delta").option("versionAsOf", prev_version).load("Tables/sales_silver")
silver_after  = spark.read.format("delta").option("versionAsOf", last_version).load("Tables/sales_silver")
key_cols  = ["SalesOrderNumber","OrderDate","CustomerName","Item"]
data_cols = ["Quantity","UnitPrice","Tax","Email","FileName","IsFlagged","ModifiedTS"]
inserted_rows = silver_after.join(silver_before,on=key_cols,how="left_anti").withColumn("Status", lit("Inserted"))
diff_expr = sum([when(col(f"after.{c}") != col(f"before.{c}"),1).otherwise(0) for c in data_cols])
updated_rows = silver_after.alias("after").join(silver_before.alias("before"),on=key_cols,how="inner").filter(diff_expr>0)
updated_rows = updated_rows.select([col(f"after.{c}") for c in silver_after.columns]+[lit("Updated").alias("Status")])
inserted_rows = inserted_rows.select([col(c) for c in silver_after.columns]+[col("Status")])
final_df = inserted_rows.unionByName(updated_rows)
display(final_df.orderBy(col("Status").desc(), col("ModifiedTS").desc()))
print("Inserted rows:", inserted_rows.count())
print("Updated rows:", updated_rows.count())


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.functions import col

deltaTable = DeltaTable.forPath(spark, "Tables/sales_silver")
history_df = deltaTable.history()
last_version = history_df.select("version").orderBy(col("version").desc()).first()[0]
prev_version = last_version - 1

silver_before = spark.read.format("delta").option("versionAsOf", prev_version).load("Tables/sales_silver")
silver_after = spark.read.format("delta").option("versionAsOf", last_version).load("Tables/sales_silver")

key_cols = ["SalesOrderNumber","OrderDate","CustomerName","Item"]
# data_cols = ["Quantity","UnitPrice","Tax","Email","FileName","IsFlagged","ModifiedTS"]
data_cols = ["Quantity","UnitPrice","Tax","Email","FileName","IsFlagged","ModifiedTS"]  # Added ModifiedTS

diff_expr = sum([(col(f"after.{c}") != col(f"before.{c}")).cast("int") for c in data_cols])

changed_rows = silver_after.alias("after").join(
    silver_before.alias("before"),
    on=key_cols,
    how="inner"
).filter(diff_expr > 0)

# Сначала ts_prev и ts_new, потом остальные колонки
display(
    changed_rows.select(
        col("before.ModifiedTS").alias("ts_prev"),
        col("after.ModifiedTS").alias("ts_new"),
        *key_cols,
        *[col(f"after.{c}") for c in data_cols if c != "ModifiedTS"]
    )
)
print("Number of truly changed rows:", changed_rows.count())


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import DeltaTable
from pyspark.sql.functions import col

# Ссылка на таблицу
deltaTable = DeltaTable.forPath(spark, "Tables/sales_silver")

# Берём историю
history_df = deltaTable.history(7)  # последние 3 операции

# Показываем нужные колонки
display(history_df.select("version","timestamp","operation","operationParameters"))


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# dimdate_gold
from pyspark.sql.types import *
from delta.tables import*
    
# Define the schema for the dimdate_gold table
DeltaTable.createIfNotExists(spark) \
    .tableName("sales.dimdate_gold") \
    .addColumn("OrderDate", DateType()) \
    .addColumn("Day", IntegerType()) \
    .addColumn("Month", IntegerType()) \
    .addColumn("Year", IntegerType()) \
    .addColumn("mmmyyyy", StringType()) \
    .addColumn("yyyymm", StringType()) \
    .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Load data to the dataframe as a starting point to create the gold layer
df = spark.read.table("Sales.sales_silver")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.functions import col, dayofmonth, month, year, date_format
    
# Create dataframe for dimDate_gold
    
dfdimDate_gold = df.dropDuplicates(["OrderDate"]).select(col("OrderDate"), \
        dayofmonth("OrderDate").alias("Day"), \
        month("OrderDate").alias("Month"), \
        year("OrderDate").alias("Year"), \
        date_format(col("OrderDate"), "MMM-yyyy").alias("mmmyyyy"), \
        date_format(col("OrderDate"), "yyyyMM").alias("yyyymm"), \
    ).orderBy("OrderDate")

# Display the first 10 rows of the dataframe to preview your data

display(dfdimDate_gold.head(10))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import *
    
#deltaTable = DeltaTable.forPath(spark, 'Tables/dimdate_gold')
deltaTable = DeltaTable.forName(spark, "sales.dimdate_gold")
    
dfUpdates = dfdimDate_gold
    
deltaTable.alias('gold') \
  .merge(
    dfUpdates.alias('updates'),
    'gold.OrderDate = updates.OrderDate'
  ) \
   .whenMatchedUpdate(set =
    {
          
    }
  ) \
 .whenNotMatchedInsert(values =
    {
      "OrderDate": "updates.OrderDate",
      "Day": "updates.Day",
      "Month": "updates.Month",
      "Year": "updates.Year",
      "mmmyyyy": "updates.mmmyyyy",
      "yyyymm": "updates.yyyymm"
    }
  ) \
  .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.types import *
from delta.tables import *
    
# Create customer_gold dimension delta table
DeltaTable.createIfNotExists(spark) \
    .tableName("sales.dimcustomer_gold") \
    .addColumn("CustomerName", StringType()) \
    .addColumn("Email",  StringType()) \
    .addColumn("First", StringType()) \
    .addColumn("Last", StringType()) \
    .addColumn("CustomerID", LongType()) \
    .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.functions import col, split
    
# Create customer_silver dataframe
    
dfdimCustomer_silver = df.dropDuplicates(["CustomerName","Email"]).select(col("CustomerName"),col("Email")) \
    .withColumn("First",split(col("CustomerName"), " ").getItem(0)) \
    .withColumn("Last",split(col("CustomerName"), " ").getItem(1)) 
    
# Display the first 10 rows of the dataframe to preview your data

display(dfdimCustomer_silver.head(10))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Next we’ll create the ID column for our customers. In a new code block, paste and run the following:
from pyspark.sql.functions import monotonically_increasing_id, col, when, coalesce, max, lit
    
dfdimCustomer_temp = spark.read.table("Sales.dimCustomer_gold")
    
MAXCustomerID = dfdimCustomer_temp.select(coalesce(max(col("CustomerID")),lit(0)).alias("MAXCustomerID")).first()[0]
    
dfdimCustomer_gold = dfdimCustomer_silver.join(dfdimCustomer_temp,(dfdimCustomer_silver.CustomerName == dfdimCustomer_temp.CustomerName) & (dfdimCustomer_silver.Email == dfdimCustomer_temp.Email), "left_anti")
    
dfdimCustomer_gold = dfdimCustomer_gold.withColumn("CustomerID",monotonically_increasing_id() + MAXCustomerID + 1)

# Display the first 10 rows of the dataframe to preview your data

display(dfdimCustomer_gold.head(10))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

print(dfdimCustomer_silver.count())
print(dfdimCustomer_temp.count())


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

dimcustomer_gold# ! то что пропущено
from delta.tables import *

#deltaTable = DeltaTable.forPath(spark, 'Tables/dimcustomer_gold')
deltaTable = DeltaTable.forName(spark, 'sales.dimcustomer_gold')
    
dfUpdates = dfdimCustomer_gold
    
deltaTable.alias('gold') \
  .merge(
    dfUpdates.alias('updates'),
    'gold.CustomerName = updates.CustomerName AND gold.Email = updates.Email'
  ) \
   .whenMatchedUpdate(set =
    {
          
    }
  ) \
 .whenNotMatchedInsert(values =
    {
      "CustomerName": "updates.CustomerName",
      "Email": "updates.Email",
      "First": "updates.First",
      "Last": "updates.Last",
      "CustomerID": "updates.CustomerID"
    }
  ) \
  .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.types import *
from delta.tables import *
    
DeltaTable.createIfNotExists(spark) \
    .tableName("sales.dimproduct_gold") \
    .addColumn("ItemName", StringType()) \
    .addColumn("ItemID", LongType()) \
    .addColumn("ItemInfo", StringType()) \
    .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.functions import col, split, lit, when
    
# Create product_silver dataframe
    
dfdimProduct_silver = df.dropDuplicates(["Item"]).select(col("Item")) \
    .withColumn("ItemName",split(col("Item"), ", ").getItem(0)) \
    .withColumn("ItemInfo",when((split(col("Item"), ", ").getItem(1).isNull() | (split(col("Item"), ", ").getItem(1)=="")),lit("")).otherwise(split(col("Item"), ", ").getItem(1))) 
    
# Display the first 10 rows of the dataframe to preview your data

display(dfdimProduct_silver.head(10))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.functions import monotonically_increasing_id, col, lit, max, coalesce
    
#dfdimProduct_temp = dfdimProduct_silver
dfdimProduct_temp = spark.read.table("Sales.dimProduct_gold")
    
MAXProductID = dfdimProduct_temp.select(coalesce(max(col("ItemID")),lit(0)).alias("MAXItemID")).first()[0]
    
dfdimProduct_gold = dfdimProduct_silver.join(dfdimProduct_temp,(dfdimProduct_silver.ItemName == dfdimProduct_temp.ItemName) & (dfdimProduct_silver.ItemInfo == dfdimProduct_temp.ItemInfo), "left_anti")
    
dfdimProduct_gold = dfdimProduct_gold.withColumn("ItemID",monotonically_increasing_id() + MAXProductID + 1)
    
# Display the first 10 rows of the dataframe to preview your data

display(dfdimProduct_gold.head(10))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from delta.tables import *
    
#deltaTable = DeltaTable.forPath(spark, 'Tables/dimproduct_gold')
deltaTable = DeltaTable.forName(spark, "sales.dimproduct_gold")

dfUpdates = dfdimProduct_gold
            
deltaTable.alias('gold') \
  .merge(
        dfUpdates.alias('updates'),
        'gold.ItemName = updates.ItemName AND gold.ItemInfo = updates.ItemInfo'
        ) \
        .whenMatchedUpdate(set =
        {
               
        }
        ) \
        .whenNotMatchedInsert(values =
         {
          "ItemName": "updates.ItemName",
          "ItemInfo": "updates.ItemInfo",
          "ItemID": "updates.ItemID"
          }
          ) \
          .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.types import *
from delta.tables import *
    
DeltaTable.createIfNotExists(spark) \
    .tableName("sales.factsales_gold") \
    .addColumn("CustomerID", LongType()) \
    .addColumn("ItemID", LongType()) \
    .addColumn("OrderDate", DateType()) \
    .addColumn("Quantity", IntegerType()) \
    .addColumn("UnitPrice", FloatType()) \
    .addColumn("Tax", FloatType()) \
    .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.functions import col
    
dfdimCustomer_temp = spark.read.table("Sales.dimCustomer_gold")
dfdimProduct_temp = spark.read.table("Sales.dimProduct_gold")
    
df = df.withColumn("ItemName",split(col("Item"), ", ").getItem(0)) \
    .withColumn("ItemInfo",when((split(col("Item"), ", ").getItem(1).isNull() | (split(col("Item"), ", ").getItem(1)=="")),lit("")).otherwise(split(col("Item"), ", ").getItem(1))) \
    
    
# Create Sales_gold dataframe
    
dffactSales_gold = df.alias("df1").join(dfdimCustomer_temp.alias("df2"),(df.CustomerName == dfdimCustomer_temp.CustomerName) & (df.Email == dfdimCustomer_temp.Email), "left") \
        .join(dfdimProduct_temp.alias("df3"),(df.ItemName == dfdimProduct_temp.ItemName) & (df.ItemInfo == dfdimProduct_temp.ItemInfo), "left") \
    .select(col("df2.CustomerID") \
        , col("df3.ItemID") \
        , col("df1.OrderDate") \
        , col("df1.Quantity") \
        , col("df1.UnitPrice") \
        , col("df1.Tax") \
    ).orderBy(col("df1.OrderDate"), col("df2.CustomerID"), col("df3.ItemID"))
    
# Display the first 10 rows of the dataframe to preview your data
    
display(dffactSales_gold.head(10))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#spark.sql("TRUNCATE TABLE sales.factsales_gold")


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Показать первые 10 строк
dfUpdates.show(10, truncate=False)

# Вывести только столбец CustomerID
dfUpdates.select("CustomerID").show(10)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#TF
from delta.tables import *
    
#deltaTable = DeltaTable.forPath(spark, 'Tables/factsales_gold')
deltaTable = DeltaTable.forName(spark, 'sales.factsales_gold')
    
dfUpdates = dffactSales_gold
    
deltaTable.alias('gold') \
  .merge(
    dfUpdates.alias('updates'),
    'gold.OrderDate = updates.OrderDate AND gold.CustomerID = updates.CustomerID AND gold.ItemID = updates.ItemID'
  ) \
   .whenMatchedUpdate(set =
    {
          
    }
  ) \
 .whenNotMatchedInsert(values =
    {
      "CustomerID": "updates.CustomerID",
      "ItemID": "updates.ItemID",
      "OrderDate": "updates.OrderDate",
      "Quantity": "updates.Quantity",
      "UnitPrice": "updates.UnitPrice",
      "Tax": "updates.Tax"
    }
  ) \
  .execute()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
