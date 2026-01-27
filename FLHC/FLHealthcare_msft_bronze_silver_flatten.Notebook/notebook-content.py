# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "9e2d3b3a-48cd-49cd-879e-c2eae18e4524",
# META       "default_lakehouse_name": "FLHealthcare_msft_silver",
# META       "default_lakehouse_workspace_id": "50c61bd5-9f08-4621-b50d-05664ceabef3"
# META     },
# META     "environment": {
# META       "environmentId": "36573456-c0c6-b21c-40f8-e688a532b2a9",
# META       "workspaceId": "00000000-0000-0000-0000-000000000000"
# META     }
# META   }
# META }

# MARKDOWN ********************

# ##### WARNING
# The following notebook is intended to be read only. Please do not modify the contents of this notebook.


# CELL ********************

%run FLHealthcare_msft_config_notebook

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": false
# META }

# CELL ********************

%run FLHealthcare_msft_config_notebook {"enable_spark_setup" : true, "enable_packages_mount" : false}

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": false
# META }

# PARAMETERS CELL ********************

inline_params = "{}"

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": false
# META }

# CELL ********************

from microsoft.fabric.hls.hds.services.silver_ingestion_service import SilverIngestionService
import json

# convert inline params into dictionary
inline_params_dict = json.loads(inline_params)

silver_ingestion_service = SilverIngestionService(
        spark=spark,
        workspace_name=workspace_name, 
        solution_name=solution_name,
        admin_lakehouse_name=administration_database_name,
        inline_params=inline_params_dict,
        one_lake_endpoint=one_lake_endpoint
)

silver_ingestion_service.run()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": false
# META }

# CELL ********************

mssparkutils.fs.unmount(packages_mount_name)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": false
# META }

# CELL ********************

# Путь к сервису Silver в OneLake
silver_path = "abfss://50c61bd5-9f08-4621-b50d-05664ceabef3@onelake.dfs.fabric.microsoft.com/hds_packages/microsoft/fabric/hls/hds/services/silver_ingestion_service.py"

# Посмотреть первые 1000 символов (для проверки)
print(mssparkutils.fs.head(silver_path, 1000))

# Если хочешь весь файл — можно использовать цикл:
max_bytes = 10000  # можно увеличить по необходимости
offset = 0

while True:
    chunk = mssparkutils.fs.head(silver_path, max_bytes, offset)
    if not chunk:
        break
    print(chunk)
    offset += max_bytes


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

silver_path = "abfss://50c61bd5-9f08-4621-b50d-05664ceabef3@onelake.dfs.fabric.microsoft.com/hds_packages/microsoft/fabric/hls/hds/services/silver_ingestion_service.py"
# dbutils.fs.ls(silver_path)
mssparkutils.fs.ls(silver_path)

# Посмотреть первые 1000 символов (для проверки)
# print(mssparkutils.fs.head(silver_path, 1000))


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
