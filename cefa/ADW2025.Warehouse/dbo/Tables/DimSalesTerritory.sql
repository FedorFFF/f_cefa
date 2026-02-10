CREATE TABLE [dbo].[DimSalesTerritory] (

	[SalesTerritoryKey] int NOT NULL, 
	[SalesTerritoryAlternateKey] int NULL, 
	[SalesTerritoryRegion] varchar(100) NOT NULL, 
	[SalesTerritoryCountry] varchar(100) NOT NULL, 
	[SalesTerritoryGroup] varchar(100) NULL, 
	[SalesTerritoryImage] varbinary(max) NULL
);


GO
ALTER TABLE [dbo].[DimSalesTerritory] ADD CONSTRAINT AK_DimSalesTerritory_SalesTerritoryAlternateKey unique NONCLUSTERED ([SalesTerritoryAlternateKey]);
GO
ALTER TABLE [dbo].[DimSalesTerritory] ADD CONSTRAINT PK_DimSalesTerritory_SalesTerritoryKey primary key NONCLUSTERED ([SalesTerritoryKey]);