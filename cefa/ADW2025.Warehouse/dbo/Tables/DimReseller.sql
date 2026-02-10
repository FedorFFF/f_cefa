CREATE TABLE [dbo].[DimReseller] (

	[ResellerKey] int NOT NULL, 
	[GeographyKey] int NULL, 
	[ResellerAlternateKey] varchar(30) NULL, 
	[Phone] varchar(50) NULL, 
	[BusinessType] varchar(20) NOT NULL, 
	[ResellerName] varchar(100) NOT NULL, 
	[NumberEmployees] int NULL, 
	[OrderFrequency] char(1) NULL, 
	[OrderMonth] int NULL, 
	[FirstOrderYear] int NULL, 
	[LastOrderYear] int NULL, 
	[ProductLine] varchar(100) NULL, 
	[AddressLine1] varchar(120) NULL, 
	[AddressLine2] varchar(120) NULL, 
	[AnnualSales] decimal(18,4) NULL, 
	[BankName] varchar(100) NULL, 
	[MinPaymentType] int NULL, 
	[MinPaymentAmount] decimal(18,4) NULL, 
	[AnnualRevenue] decimal(18,4) NULL, 
	[YearOpened] int NULL
);