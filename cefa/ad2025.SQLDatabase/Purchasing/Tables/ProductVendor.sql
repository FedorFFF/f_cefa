CREATE TABLE [Purchasing].[ProductVendor] (
    [ProductID]        INT       NULL,
    [BusinessEntityID] INT       NULL,
    [AverageLeadTime]  INT       NULL,
    [StandardPrice]    MONEY     NULL,
    [LastReceiptCost]  MONEY     NULL,
    [LastReceiptDate]  DATETIME  NULL,
    [MinOrderQty]      INT       NULL,
    [MaxOrderQty]      INT       NULL,
    [OnOrderQty]       INT       NULL,
    [UnitMeasureCode]  NCHAR (3) NULL,
    [ModifiedDate]     DATETIME  NULL
);


GO

