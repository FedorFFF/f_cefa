CREATE TABLE [dbo].[DimProductCategory] (

	[ProductCategoryKey] int NOT NULL, 
	[ProductCategoryAlternateKey] int NULL, 
	[EnglishProductCategoryName] varchar(100) NOT NULL, 
	[SpanishProductCategoryName] varchar(100) NOT NULL, 
	[FrenchProductCategoryName] varchar(100) NOT NULL
);


GO
ALTER TABLE [dbo].[DimProductCategory] ADD CONSTRAINT AK_DimProductCategory_ProductCategoryAlternateKey unique NONCLUSTERED ([ProductCategoryAlternateKey]);
GO
ALTER TABLE [dbo].[DimProductCategory] ADD CONSTRAINT PK_DimProductCategory_ProductCategoryKey primary key NONCLUSTERED ([ProductCategoryKey]);