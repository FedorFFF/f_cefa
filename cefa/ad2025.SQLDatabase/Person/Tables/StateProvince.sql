CREATE TABLE [Person].[StateProvince] (
    [StateProvinceID]         INT              NULL,
    [StateProvinceCode]       NCHAR (3)        NULL,
    [CountryRegionCode]       NVARCHAR (3)     NULL,
    [IsOnlyStateProvinceFlag] BIT              NULL,
    [Name]                    NVARCHAR (50)    NULL,
    [TerritoryID]             INT              NULL,
    [rowguid]                 UNIQUEIDENTIFIER NULL,
    [ModifiedDate]            DATETIME         NULL
);


GO

