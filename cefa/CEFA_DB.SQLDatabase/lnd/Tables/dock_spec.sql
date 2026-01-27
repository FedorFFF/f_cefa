CREATE TABLE [lnd].[dock_spec] (
    [record_type]       VARCHAR (50)   NULL,
    [docket_num]        VARCHAR (100)  NULL,
    [doc_spec]          VARCHAR (100)  NULL,
    [spec_time]         VARCHAR (50)   NULL,
    [dock_cnt]          VARCHAR (50)   NULL,
    [dock_sum]          VARCHAR (50)   NULL,
    [continuance_count] VARCHAR (50)   NULL,
    [last_action_date]  VARCHAR (50)   NULL,
    [system_ts]         VARCHAR (100)  NULL,
    [sf_batch_id]       BIGINT         NULL,
    [sf_src_file_name]  VARCHAR (8000) NULL
);


GO

