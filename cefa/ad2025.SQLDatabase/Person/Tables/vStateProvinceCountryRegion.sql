CREATE TABLE [Person].[vStateProvinceCountryRegion] (
    [StateProvinceID]         INT           NULL,
    [StateProvinceCode]       NCHAR (3)     NULL,
    [IsOnlyStateProvinceFlag] BIT           NULL,
    [StateProvinceName]       NVARCHAR (50) NULL,
    [TerritoryID]             INT           NULL,
    [CountryRegionCode]       NVARCHAR (3)  NULL,
    [CountryRegionName]       NVARCHAR (50) NULL
);


GO

