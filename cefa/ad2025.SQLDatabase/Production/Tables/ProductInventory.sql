CREATE TABLE [Production].[ProductInventory] (
    [ProductID]    INT              NULL,
    [LocationID]   SMALLINT         NULL,
    [Shelf]        NVARCHAR (10)    NULL,
    [Bin]          TINYINT          NULL,
    [Quantity]     SMALLINT         NULL,
    [rowguid]      UNIQUEIDENTIFIER NULL,
    [ModifiedDate] DATETIME         NULL
);


GO

