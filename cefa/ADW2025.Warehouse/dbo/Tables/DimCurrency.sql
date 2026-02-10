CREATE TABLE [dbo].[DimCurrency] (

	[CurrencyKey] int NOT NULL, 
	[CurrencyAlternateKey] varchar(3) NOT NULL, 
	[CurrencyName] varchar(100) NOT NULL
);


GO
ALTER TABLE [dbo].[DimCurrency] ADD CONSTRAINT PK_DimCurrency_CurrencyKey primary key NONCLUSTERED ([CurrencyKey]);