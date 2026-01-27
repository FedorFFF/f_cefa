CREATE TABLE [lnd2].[dock_spec] (
    [record_type]       VARCHAR (10)    NOT NULL,
    [docket_num]        VARCHAR (100)   NOT NULL,
    [doc_spec]          VARCHAR (100)   NOT NULL,
    [spec_time]         TIME (0)        NULL,
    [dock_cnt]          INT             NULL,
    [dock_sum]          DECIMAL (19, 2) NULL,
    [continuance_count] INT             NULL,
    [last_action_date]  DATETIME2 (0)   NULL,
    [system_ts]         DATETIME2 (0)   NULL,
    [sf_batch_id]       BIGINT          NULL,
    [sf_src_file_name]  VARCHAR (8000)  NULL
);


GO

