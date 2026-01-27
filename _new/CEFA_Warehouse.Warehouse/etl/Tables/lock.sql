CREATE TABLE [etl].[lock] (

	[lock_id] int NOT NULL, 
	[dtm_lock] datetime2(0) NULL, 
	[process_name] varchar(500) NULL, 
	[num_session] int NULL, 
	[last_batch_id] bigint NULL, 
	[temp_column] int NULL
);