CREATE TABLE [dbo].[DimGeography] (

	[GeographyKey] int NOT NULL, 
	[City] varchar(60) NULL, 
	[StateProvinceCode] varchar(6) NULL, 
	[StateProvinceName] varchar(100) NULL, 
	[CountryRegionCode] varchar(6) NULL, 
	[EnglishCountryRegionName] varchar(100) NULL, 
	[SpanishCountryRegionName] varchar(100) NULL, 
	[FrenchCountryRegionName] varchar(100) NULL, 
	[PostalCode] varchar(30) NULL, 
	[SalesTerritoryKey] int NULL, 
	[IpAddressLocator] varchar(30) NULL
);


GO
ALTER TABLE [dbo].[DimGeography] ADD CONSTRAINT PK_DimGeography_GeographyKey primary key NONCLUSTERED ([GeographyKey]);
GO
ALTER TABLE [dbo].[DimGeography] ADD CONSTRAINT FK_DimGeography_DimSalesTerritory FOREIGN KEY ([SalesTerritoryKey]) REFERENCES [dbo].[DimSalesTerritory]([SalesTerritoryKey]);