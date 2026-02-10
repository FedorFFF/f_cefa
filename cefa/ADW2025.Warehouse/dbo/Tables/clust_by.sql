CREATE TABLE [dbo].[clust_by] (

	[SalesOrderNumber] varchar(20) NOT NULL, 
	[SalesOrderLineNumber] int NOT NULL, 
	[ResellerKey] int NOT NULL, 
	[ProductKey] int NOT NULL, 
	[OrderDateKey] int NOT NULL, 
	[SalesAmount] decimal(18,2) NULL
)
 WITH (CLUSTER BY([OrderDateKey]));