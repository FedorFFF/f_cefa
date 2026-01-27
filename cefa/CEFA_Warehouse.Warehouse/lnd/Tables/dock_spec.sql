CREATE TABLE [lnd].[dock_spec] (

	[record_type] varchar(50) NULL, 
	[docket_num] varchar(100) NULL, 
	[doc_spec] varchar(100) NULL, 
	[spec_time] varchar(50) NULL, 
	[dock_cnt] varchar(50) NULL, 
	[dock_sum] varchar(50) NULL, 
	[continuance_count] varchar(50) NULL, 
	[last_action_date] varchar(50) NULL, 
	[system_ts] varchar(100) NULL, 
	[sf_batch_id] bigint NULL, 
	[sf_src_file_name] varchar(8000) NULL
);