CREATE TABLE [Sales].[SalesPerson] (
    [BusinessEntityID] INT              NULL,
    [TerritoryID]      INT              NULL,
    [SalesQuota]       MONEY            NULL,
    [Bonus]            MONEY            NULL,
    [CommissionPct]    SMALLMONEY       NULL,
    [SalesYTD]         MONEY            NULL,
    [SalesLastYear]    MONEY            NULL,
    [rowguid]          UNIQUEIDENTIFIER NULL,
    [ModifiedDate]     DATETIME         NULL
);


GO

