CREATE TABLE [dbo].[geo-2] (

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
ALTER TABLE [dbo].[geo-2] ADD CONSTRAINT PK__geo-2__F81E8E6A36060657 primary key NONCLUSTERED ([GeographyKey]);