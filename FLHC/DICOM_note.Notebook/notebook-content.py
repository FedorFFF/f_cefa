# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "environment": {
# META       "environmentId": "36573456-c0c6-b21c-40f8-e688a532b2a9",
# META       "workspaceId": "00000000-0000-0000-0000-000000000000"
# META     }
# META   }
# META }

# CELL ********************

# Define the source and destination folders
#abfs_path = "[ABFS  path]"
abfs_path = "abfss://50c61bd5-9f08-4621-b50d-05664ceabef3@onelake.dfs.fabric.microsoft.com/6eb690b5-f650-419c-9bc0-b62ef39c678b/Files"
source_folder = f"{abfs_path}/SampleData/Imaging/DICOM/DICOM-HDS/340ImagingStudies"
destination_folder = f"{abfs_path}/Ingest/Imaging/DICOM/DICOM-HDS/"
# Define the files to be copied
files_to_copy = [
    "Joe-SIIM.zip",
    "Sally-SIIM.zip"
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

# CELL ********************

import json
# fix config
# Define the source file path
#abfs_path = "[ABFS path]"
abfs_path = "abfss://50c61bd5-9f08-4621-b50d-05664ceabef3@onelake.dfs.fabric.microsoft.com/fb45d3cf-9c42-40d0-ae86-f069806f85ad/Files"
source_file_path = f"{abfs_path}/system-configurations/deploymentParametersConfiguration.json"

# Step 1: Read the JSON file content (first 1MB)
file_content = mssparkutils.fs.head(source_file_path, 1024 * 1024)  # Read the first MB of the file

# Step 2: Parse the JSON data
json_data = json.loads(file_content)

# Step 3: Iterate over all activities and update the parameters (source_path_pattern, move_failed_files_enabled, compression_enabled)
if "activities" in json_data:
 for activity_id, activity_data in json_data["activities"].items():

     # Check if the activity name partially matches " msft_fhir_ndjson_bronze_ingestion"
     if "name" in activity_data and "msft_fhir_ndjson_bronze_ingestion" in activity_data["name"]:
         if "parameters" in activity_data:
             parameters = activity_data["parameters"]

             # Modify source_path_pattern
             if "source_path_pattern" in parameters:
                 current_path = parameters["source_path_pattern"]
                 updated_path = current_path.replace('/Files/External/Clinical/FHIR-NDJSON', '/Files/Process/Clinical/FHIR-NDJSON')
                 parameters["source_path_pattern"] = updated_path
                 print(f"Updated source_path_pattern for activity {activity_id}")

             # Set move_failed_files_enabled to "false"
             if "move_failed_files_enabled" in parameters:
                 parameters["move_failed_files_enabled"] = "true"
                 print(f"Set move_failed_files_enabled to true for activity {activity_id}")

             # Set compression_enabled to "false"
             if "compression_enabled" in parameters:
                 parameters["compression_enabled"] = "true"
                 print(f"Set compression_enabled to true for activity {activity_id}")
     else:
         print(f"Activity {activity_id} does not match the filter")
else:
 raise KeyError("No activities found in the JSON file")

# Step 4: Convert the modified JSON data back to string
modified_json_content = json.dumps(json_data, indent=4)

# Step 5: Delete the existing file (to avoid FileAlreadyExistsException)
mssparkutils.fs.rm(source_file_path)

# Step 6: Save the modified JSON content back to the destination file
mssparkutils.fs.put(source_file_path, modified_json_content)

# Confirm that the modification was successful
print(f"Modified parameters in {source_file_path}")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
