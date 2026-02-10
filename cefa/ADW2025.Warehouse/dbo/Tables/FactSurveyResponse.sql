CREATE TABLE [dbo].[FactSurveyResponse] (

	[SurveyResponseKey] int NOT NULL, 
	[DateKey] int NOT NULL, 
	[CustomerKey] int NOT NULL, 
	[ProductCategoryKey] int NOT NULL, 
	[EnglishProductCategoryName] varchar(100) NOT NULL, 
	[ProductSubcategoryKey] int NOT NULL, 
	[EnglishProductSubcategoryName] varchar(100) NOT NULL, 
	[Date] datetime2(6) NULL
);