CREATE TABLE [Purchasing].[ShipMethod] (
    [ShipMethodID] INT              NULL,
    [Name]         NVARCHAR (50)    NULL,
    [ShipBase]     MONEY            NULL,
    [ShipRate]     MONEY            NULL,
    [rowguid]      UNIQUEIDENTIFIER NULL,
    [ModifiedDate] DATETIME         NULL
);


GO

