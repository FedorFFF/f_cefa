CREATE TABLE [dbo].[DimProductSubcategory] (

	[ProductSubcategoryKey] int NOT NULL, 
	[ProductSubcategoryAlternateKey] int NULL, 
	[EnglishProductSubcategoryName] varchar(100) NOT NULL, 
	[SpanishProductSubcategoryName] varchar(100) NOT NULL, 
	[FrenchProductSubcategoryName] varchar(100) NOT NULL, 
	[ProductCategoryKey] int NULL
);


GO
ALTER TABLE [dbo].[DimProductSubcategory] ADD CONSTRAINT AK_DimProductSubcategory_ProductSubcategoryAlternateKey unique NONCLUSTERED ([ProductSubcategoryAlternateKey]);
GO
ALTER TABLE [dbo].[DimProductSubcategory] ADD CONSTRAINT PK_DimProductSubcategory_ProductSubcategoryKey primary key NONCLUSTERED ([ProductSubcategoryKey]);
GO
ALTER TABLE [dbo].[DimProductSubcategory] ADD CONSTRAINT FK_DimProductSubcategory_DimProductCategory FOREIGN KEY ([ProductCategoryKey]) REFERENCES [dbo].[DimProductCategory]([ProductCategoryKey]);