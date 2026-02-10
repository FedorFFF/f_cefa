CREATE TABLE [Production].[Document] (
    [DocumentNode]    NVARCHAR (892)   NULL,
    [DocumentLevel]   SMALLINT         NULL,
    [Title]           NVARCHAR (50)    NULL,
    [Owner]           INT              NULL,
    [FolderFlag]      BIT              NULL,
    [FileName]        NVARCHAR (400)   NULL,
    [FileExtension]   NVARCHAR (8)     NULL,
    [Revision]        NCHAR (5)        NULL,
    [ChangeNumber]    INT              NULL,
    [Status]          TINYINT          NULL,
    [DocumentSummary] NVARCHAR (MAX)   NULL,
    [Document]        VARBINARY (MAX)  NULL,
    [rowguid]         UNIQUEIDENTIFIER NULL,
    [ModifiedDate]    DATETIME         NULL
);


GO

