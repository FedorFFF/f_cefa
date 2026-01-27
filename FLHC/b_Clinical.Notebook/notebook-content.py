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

# Define the source and destination folders
#files_path="[ABFS path]"
files_path="abfss://50c61bd5-9f08-4621-b50d-05664ceabef3@onelake.dfs.fabric.microsoft.com/6eb690b5-f650-419c-9bc0-b62ef39c678b/Files"
source_folder = F"{files_path}/SampleData/Clinical/FHIR-NDJSON/FHIR-HDS/51KSyntheticPatients"
destination_folder = F"{files_path}/Ingest/Clinical/FHIR-NDJSON/FHIR-HDS/"
# Define the files to be copied
files_to_copy = [
    "Encounter.ndjson",
    "Condition.ndjson",
    "MedicationRequest.ndjson",
    "Observation.ndjson",
    "Patient.ndjson",
    "Practitioner.ndjson",
    "PractitionerRole.ndjson",
    "Procedure.ndjson",
    "CarePlan.ndjson",
    "Goal.ndjson",
    "Location.ndjson",
    "Appointment.ndjson"
]
# List all files in the source folder
files_in_source = mssparkutils.fs.ls(source_folder)
# Copy only the specified files to the destination folder
for file in files_in_source:
    file_path = file.path  # Get the full path of the file
    file_name = file.name  # Get the file name

    # Check if the file is in the list of files to copy
    if file_name in files_to_copy:
        destination_file_path = destination_folder + file_name  # Construct destination file path

        try:
            print(f"Copying: {file_name}")
            # Copy the file to the destination folder
            mssparkutils.fs.fastcp(file_path, destination_file_path)
            print(f"Copied: {file_name}")
        except Exception as e:
            print(f"Failed to copy {file_name}: {e}")
print(f"Selected files copied successfully from {source_folder} to {destination_folder}.")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
