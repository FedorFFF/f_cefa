CREATE TABLE [lnd].[mdfr_docket_D] (
    [record_type]       VARCHAR (50)   NULL,
    [docket_num]        VARCHAR (100)  NULL,
    [agency_code]       VARCHAR (50)   NULL,
    [cit_ref_id]        VARCHAR (100)  NULL,
    [court_date]        DATE           NULL,
    [court_time]        TIME (0)       NULL,
    [judge_id]          VARCHAR (100)  NULL,
    [room_id]           VARCHAR (100)  NULL,
    [hearing_type]      VARCHAR (100)  NULL,
    [case_status]       VARCHAR (100)  NULL,
    [attorney_id]       VARCHAR (100)  NULL,
    [continuance_count] VARCHAR (50)   NULL,
    [last_action_date]  DATE           NULL,
    [system_ts]         VARCHAR (100)  NULL,
    [sf_batch_id]       BIGINT         NULL,
    [sf_src_file_name]  VARCHAR (8000) NULL
);


GO

