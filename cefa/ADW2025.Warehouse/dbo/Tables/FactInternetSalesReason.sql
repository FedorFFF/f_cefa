CREATE TABLE [dbo].[FactInternetSalesReason] (

	[SalesOrderNumber] varchar(40) NOT NULL, 
	[SalesOrderLineNumber] int NOT NULL, 
	[SalesReasonKey] int NOT NULL
);


GO
ALTER TABLE [dbo].[FactInternetSalesReason] ADD CONSTRAINT FK_FactInternetSalesReason_DimSalesReason FOREIGN KEY ([SalesReasonKey]) REFERENCES [dbo].[DimSalesReason]([SalesReasonKey]);