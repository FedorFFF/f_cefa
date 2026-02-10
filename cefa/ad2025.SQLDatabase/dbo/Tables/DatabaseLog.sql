CREATE TABLE [dbo].[DatabaseLog] (
    [DatabaseLogID] INT            NULL,
    [PostTime]      DATETIME       NULL,
    [DatabaseUser]  NVARCHAR (128) NULL,
    [Event]         NVARCHAR (128) NULL,
    [Schema]        NVARCHAR (128) NULL,
    [Object]        NVARCHAR (128) NULL,
    [TSQL]          NVARCHAR (MAX) NULL,
    [XmlEvent]      VARCHAR (MAX)  NULL
);


GO

