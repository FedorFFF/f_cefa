CREATE TABLE [lnd2].[dock_spec] (

	[record_type] varchar(10) NOT NULL, 
	[docket_num] varchar(100) NOT NULL, 
	[doc_spec] varchar(100) NOT NULL, 
	[spec_time] time(0) NULL, 
	[dock_cnt] int NULL, 
	[dock_sum] decimal(19,2) NULL, 
	[continuance_count] int NULL, 
	[last_action_date] datetime2(0) NULL, 
	[system_ts] datetime2(0) NULL, 
	[sf_batch_id] bigint NULL, 
	[sf_src_file_name] varchar(8000) NULL
);