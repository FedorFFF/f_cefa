CREATE TABLE [dbo].[FactResellerSales] (

	[ProductKey] int NOT NULL, 
	[OrderDateKey] int NOT NULL, 
	[DueDateKey] int NOT NULL, 
	[ShipDateKey] int NOT NULL, 
	[ResellerKey] int NOT NULL, 
	[EmployeeKey] int NOT NULL, 
	[PromotionKey] int NOT NULL, 
	[CurrencyKey] int NOT NULL, 
	[SalesTerritoryKey] int NOT NULL, 
	[SalesOrderNumber] varchar(40) NOT NULL, 
	[SalesOrderLineNumber] int NOT NULL, 
	[RevisionNumber] int NULL, 
	[OrderQuantity] smallint NULL, 
	[UnitPrice] decimal(18,4) NULL, 
	[ExtendedAmount] decimal(18,4) NULL, 
	[UnitPriceDiscountPct] float NULL, 
	[DiscountAmount] float NULL, 
	[ProductStandardCost] decimal(18,4) NULL, 
	[TotalProductCost] decimal(18,4) NULL, 
	[SalesAmount] decimal(18,4) NULL, 
	[TaxAmt] decimal(18,4) NULL, 
	[Freight] decimal(18,4) NULL, 
	[CarrierTrackingNumber] varchar(50) NULL, 
	[CustomerPONumber] varchar(50) NULL, 
	[OrderDate] datetime2(6) NULL, 
	[DueDate] datetime2(6) NULL, 
	[ShipDate] datetime2(6) NULL
);


GO
ALTER TABLE [dbo].[FactResellerSales] ADD CONSTRAINT FK_FactResellerSales_DimCurrency FOREIGN KEY ([CurrencyKey]) REFERENCES [dbo].[DimCurrency]([CurrencyKey]);