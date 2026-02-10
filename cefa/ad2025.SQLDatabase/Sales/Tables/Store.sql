CREATE TABLE [Sales].[Store] (
    [BusinessEntityID] INT              NULL,
    [Name]             NVARCHAR (50)    NULL,
    [SalesPersonID]    INT              NULL,
    [Demographics]     VARCHAR (MAX)    NULL,
    [rowguid]          UNIQUEIDENTIFIER NULL,
    [ModifiedDate]     DATETIME         NULL
);


GO

