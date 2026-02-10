CREATE TABLE [dbo].[ErrorLog] (
    [ErrorLogID]     INT             NULL,
    [ErrorTime]      DATETIME        NULL,
    [UserName]       NVARCHAR (128)  NULL,
    [ErrorNumber]    INT             NULL,
    [ErrorSeverity]  INT             NULL,
    [ErrorState]     INT             NULL,
    [ErrorProcedure] NVARCHAR (126)  NULL,
    [ErrorLine]      INT             NULL,
    [ErrorMessage]   NVARCHAR (4000) NULL
);


GO

