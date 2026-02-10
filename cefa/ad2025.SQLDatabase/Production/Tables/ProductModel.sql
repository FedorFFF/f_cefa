CREATE TABLE [Production].[ProductModel] (
    [ProductModelID]     INT              NULL,
    [Name]               NVARCHAR (50)    NULL,
    [CatalogDescription] VARCHAR (MAX)    NULL,
    [Instructions]       VARCHAR (MAX)    NULL,
    [rowguid]            UNIQUEIDENTIFIER NULL,
    [ModifiedDate]       DATETIME         NULL
);


GO

