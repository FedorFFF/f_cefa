CREATE TABLE [dbo].[FactInternetSales] (

	[ProductKey] int NOT NULL, 
	[OrderDateKey] int NOT NULL, 
	[DueDateKey] int NOT NULL, 
	[ShipDateKey] int NOT NULL, 
	[CustomerKey] int NOT NULL, 
	[PromotionKey] int NOT NULL, 
	[CurrencyKey] int NOT NULL, 
	[SalesTerritoryKey] int NOT NULL, 
	[SalesOrderNumber] varchar(40) NOT NULL, 
	[SalesOrderLineNumber] int NOT NULL, 
	[RevisionNumber] int NOT NULL, 
	[OrderQuantity] smallint NOT NULL, 
	[UnitPrice] decimal(18,4) NOT NULL, 
	[ExtendedAmount] decimal(18,4) NOT NULL, 
	[UnitPriceDiscountPct] float NOT NULL, 
	[DiscountAmount] float NOT NULL, 
	[ProductStandardCost] decimal(18,4) NOT NULL, 
	[TotalProductCost] decimal(18,4) NOT NULL, 
	[SalesAmount] decimal(18,4) NOT NULL, 
	[TaxAmt] decimal(18,4) NOT NULL, 
	[Freight] decimal(18,4) NOT NULL, 
	[CarrierTrackingNumber] varchar(50) NULL, 
	[CustomerPONumber] varchar(50) NULL, 
	[OrderDate] datetime2(6) NULL, 
	[DueDate] datetime2(6) NULL, 
	[ShipDate] datetime2(6) NULL
);


GO
ALTER TABLE [dbo].[FactInternetSales] ADD CONSTRAINT FK_FactInternetSales_DimCurrency FOREIGN KEY ([CurrencyKey]) REFERENCES [dbo].[DimCurrency]([CurrencyKey]);