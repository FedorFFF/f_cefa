# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "6eb690b5-f650-419c-9bc0-b62ef39c678b",
# META       "default_lakehouse_name": "FLHealthcare_msft_bronze",
# META       "default_lakehouse_workspace_id": "50c61bd5-9f08-4621-b50d-05664ceabef3",
# META       "known_lakehouses": [
# META         {
# META           "id": "6eb690b5-f650-419c-9bc0-b62ef39c678b"
# META         }
# META       ]
# META     },
# META     "environment": {
# META       "environmentId": "36573456-c0c6-b21c-40f8-e688a532b2a9",
# META       "workspaceId": "00000000-0000-0000-0000-000000000000"
# META     }
# META   }
# META }

# CELL ********************

%run FLHealthcare_msft_config_notebook

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

bronze_lakehouse_files  = "abfss://50c61bd5-9f08-4621-b50d-05664ceabef3@onelake.dfs.fabric.microsoft.com/6eb690b5-f650-419c-9bc0-b62ef39c678b/Files"
# тот самый из бронзы bronze_lakehouse_files  = "[Files ABFS path]"

def copy_source_files_and_folders(source_path, destination_path):
    # List the contents of the source directory
    source_contents = mssparkutils.fs.ls(source_path)

    # List the contents of the destination directory
    try:
        destination_contents = mssparkutils.fs.ls(destination_path)
        destination_files = {item.path.split('/')[-1]: item.path for item in destination_contents}
    except Exception as e:
        print(f"Destination path {destination_path} does not exist or is empty. Creating the path.")
        destination_files = {}
        mssparkutils.fs.mkdirs(destination_path)

    # Copy each item inside the source directory to the destination directory
    for item in source_contents:
        item_path = item.path
        item_name = item_path.split('/')[-1]
        destination_item_path = f"{destination_path}/{item_name}"

        if item.isDir:
            # Recursively copy the contents of the directory
            copy_source_files_and_folders(item_path, destination_item_path)
        else:
            if item_name in destination_files:
                print(f"File already exists, skipping: {destination_item_path}")
            else:
                print(f"Creating new file: {destination_item_path}")
                mssparkutils.fs.cp(item_path, destination_item_path, recurse=True)

    # Define the source and destination paths with placeholder values
    data_manager_sample_data_path = f"{bronze_lakehouse_files}/SampleData/SDOH"
    bronze_lakehouse_ingest = f"{bronze_lakehouse_files}/Ingest"

    # Copy the files for the Food Environment Atlas
    sdoh_xlsx_data_path = f"{data_manager_sample_data_path}/XLSX/USDA/FoodEnvironmentAtlas"
    destination_path_xlsx = f"{bronze_lakehouse_ingest}/SDOH/XLSX/USDA/FoodEnvironmentAtlas"
    copy_source_files_and_folders(sdoh_xlsx_data_path, destination_path_xlsx)

    # Copy the files for the Rural Atlas
    sdoh_xlsx_data_path = f"{data_manager_sample_data_path}/XLSX/USDA/RuralAtlas"
    destination_path_xlsx = f"{bronze_lakehouse_ingest}/SDOH/XLSX/USDA/RuralAtlas"
    copy_source_files_and_folders(sdoh_xlsx_data_path, destination_path_xlsx)

    # Copy the files for AHRQ
    sdoh_xlsx_data_path = f"{data_manager_sample_data_path}/XLSX/USAHRQ/AHRQ"
    destination_path_xlsx = f"{bronze_lakehouse_ingest}/SDOH/XLSX/USAHRQ/AHRQ"
    copy_source_files_and_folders(sdoh_xlsx_data_path, destination_path_xlsx)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Вариант гпт
from notebookutils import mssparkutils

# Базовый путь к файлам в бронзе
bronze_lakehouse_files  = "abfss://50c61bd5-9f08-4621-b50d-05664ceabef3@onelake.dfs.fabric.microsoft.com/6eb690b5-f650-419c-9bc0-b62ef39c678b/Files"

def copy_source_files_and_folders(source_path, destination_path):
    """
    Рекурсивно копирует файлы и папки из source_path в destination_path.
    Копирует только файлы с size > 0 и выводит все действия через print.
    """
    try:
        source_contents = mssparkutils.fs.ls(source_path)
        if len(source_contents) == 0:
            print(f"[ПУСТО] Папка {source_path} пуста или файлы недоступны через API")
            return
    except Exception as e:
        print(f"[ОШИБКА] Не удалось прочитать {source_path}: {e}")
        return

    # Проверяем и создаём destination path
    try:
        destination_contents = mssparkutils.fs.ls(destination_path)
        destination_files = {item.path.split('/')[-1]: item.path for item in destination_contents}
    except Exception:
        print(f"[INFO] Destination path {destination_path} не существует. Создаём папку.")
        mssparkutils.fs.mkdirs(destination_path)
        destination_files = {}

    for item in source_contents:
        item_path = item.path
        item_name = item_path.split('/')[-1]
        destination_item_path = f"{destination_path}/{item_name}"

        if item.isDir:
            print(f"[ПАПКА] {item_path} → {destination_item_path}")
            copy_source_files_and_folders(item_path, destination_item_path)
        else:
            if item.size == 0:
                print(f"[ПРОПУСК] {item_path} (size=0)")
                continue
            if item_name in destination_files:
                print(f"[ПРОПУСК] Файл уже существует: {destination_item_path}")
            else:
                print(f"[КОПИРУЕМ] {item_path} → {destination_item_path} (size={item.size} bytes)")
                mssparkutils.fs.cp(item_path, destination_item_path, recurse=True)

# === Вызовы копирования для нужных датасетов ===

data_manager_sample_data_path = f"{bronze_lakehouse_files}/SampleData/SDOH"
bronze_lakehouse_ingest = f"{bronze_lakehouse_files}/Ingest"

datasets_to_copy = [
    ("XLSX/USDA/FoodEnvironmentAtlas", "SDOH/XLSX/USDA/FoodEnvironmentAtlas"),
    ("XLSX/USDA/RuralAtlas", "SDOH/XLSX/USDA/RuralAtlas"),
    ("XLSX/USAHRQ/AHRQ", "SDOH/XLSX/USAHRQ/AHRQ"),
]

for src_rel, dst_rel in datasets_to_copy:
    src_path = f"{data_manager_sample_data_path}/{src_rel}"
    dst_path = f"{bronze_lakehouse_ingest}/{dst_rel}"
    print(f"\n=== Копирование датасета: {src_path} → {dst_path} ===")
    copy_source_files_and_folders(src_path, dst_path)

print("\n✅ Копирование завершено")



# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# notebookutils.fs.ls("Files/Ingest/SDOH")
# notebookutils.fs.ls("Files/Ingest/SDOH/CSV")
# notebookutils.fs.ls(f"{data_manager_solution_path}/DMHSampleData/SDOH")
# SampleData/SDOH
# notebookutils.fs.ls("Files/Ingest/SDOH/CSV")
notebookutils.fs.ls("Files/SampleData/SDOH/XLSX")
 


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Путь к файлу, например USDA
# file_path = "Files/SampleData/SDOH/XLSX/USDA/sample.xlsx"

# Проверка существования файла
files = notebookutils.fs.ls("abfss://50c61bd5-9f08-4621-b50d-05664ceabef3@onelake.dfs.fabric.microsoft.com/6eb690b5-f650-419c-9bc0-b62ef39c678b/Files/SampleData/SDOH/XLSX/UKDLUHC/EnglishIndicesofDeprivation2019/")
for f in files:
    print(f.path, f.size)  # size покажет, пустой файл или нет


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from notebookutils import fs

base_path = "Files/SampleData/SDOH/XLSX"

def list_files_sizes(path):
    items = fs.ls(path)
    for item in items:
        if item.size > 0:
            print(f"File: {item.path}, Size: {item.size} bytes")
        else:
            # Если это папка, рекурсивно проверяем внутри
            try:
                list_files_sizes(item.path)
            except Exception:
                # Если не папка и size=0 → выводим
                print(f"File/Folder: {item.path}, Size: {item.size} bytes")

list_files_sizes(base_path)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# MARKDOWN ********************


# CELL ********************

# MAGIC %%sql
# MAGIC SELECT
# MAGIC   sd.SocialDeterminantName,
# MAGIC   sd.SocialDeterminantValue,
# MAGIC   sd.SocialDeterminantDescription,
# MAGIC   parsedJson.CountyName AS CountyName,
# MAGIC   parsedJson.CountyFIPS AS CountyFIPS,
# MAGIC   parsedJson.StateName AS StateName
# MAGIC FROM
# MAGIC   FLHealthcare_msft_silver.SocialDeterminant sd
# MAGIC LATERAL VIEW json_tuple(sd.LocationJson, 'STATENAME', 'COUNTYNAME', 'COUNTYFIPS') 
# MAGIC   parsedJson AS StateName, CountyName, CountyFIPS
# MAGIC WHERE
# MAGIC   sd.SocialDeterminantName IN ('GROC16', 'FFR16', 'ACS_MEDIAN_HH_INC')
# MAGIC AND sd.SocialDeterminantValue IS NOT NULL;

# METADATA ********************

# META {
# META   "language": "sparksql",
# META   "language_group": "synapse_pyspark"
# META }
