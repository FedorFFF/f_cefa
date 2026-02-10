CREATE TABLE [Sales].[SalesTerritory] (
    [TerritoryID]       INT              NULL,
    [Name]              NVARCHAR (50)    NULL,
    [CountryRegionCode] NVARCHAR (3)     NULL,
    [Group]             NVARCHAR (50)    NULL,
    [SalesYTD]          MONEY            NULL,
    [SalesLastYear]     MONEY            NULL,
    [CostYTD]           MONEY            NULL,
    [CostLastYear]      MONEY            NULL,
    [rowguid]           UNIQUEIDENTIFIER NULL,
    [ModifiedDate]      DATETIME         NULL
);


GO

