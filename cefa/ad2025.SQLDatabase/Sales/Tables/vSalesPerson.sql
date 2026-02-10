CREATE TABLE [Sales].[vSalesPerson] (
    [BusinessEntityID]  INT           NULL,
    [Title]             NVARCHAR (8)  NULL,
    [FirstName]         NVARCHAR (50) NULL,
    [MiddleName]        NVARCHAR (50) NULL,
    [LastName]          NVARCHAR (50) NULL,
    [Suffix]            NVARCHAR (10) NULL,
    [JobTitle]          NVARCHAR (50) NULL,
    [PhoneNumber]       NVARCHAR (25) NULL,
    [PhoneNumberType]   NVARCHAR (50) NULL,
    [EmailAddress]      NVARCHAR (50) NULL,
    [EmailPromotion]    INT           NULL,
    [AddressLine1]      NVARCHAR (60) NULL,
    [AddressLine2]      NVARCHAR (60) NULL,
    [City]              NVARCHAR (30) NULL,
    [StateProvinceName] NVARCHAR (50) NULL,
    [PostalCode]        NVARCHAR (15) NULL,
    [CountryRegionName] NVARCHAR (50) NULL,
    [TerritoryName]     NVARCHAR (50) NULL,
    [TerritoryGroup]    NVARCHAR (50) NULL,
    [SalesQuota]        MONEY         NULL,
    [SalesYTD]          MONEY         NULL,
    [SalesLastYear]     MONEY         NULL
);


GO

