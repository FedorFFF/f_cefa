CREATE TABLE [dbo].[DimSalesReason] (

	[SalesReasonKey] int NOT NULL, 
	[SalesReasonAlternateKey] int NOT NULL, 
	[SalesReasonName] varchar(100) NOT NULL, 
	[SalesReasonReasonType] varchar(100) NOT NULL
);


GO
ALTER TABLE [dbo].[DimSalesReason] ADD CONSTRAINT PK_DimSalesReason_SalesReasonKey primary key NONCLUSTERED ([SalesReasonKey]);