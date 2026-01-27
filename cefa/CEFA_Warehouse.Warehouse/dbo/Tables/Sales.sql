CREATE TABLE [dbo].[Sales] (

	[SaleID] int NULL, 
	[CustomerID] int NULL, 
	[SaleDate] date NULL, 
	[Amount] decimal(10,2) NULL
)
 WITH (CLUSTER BY([CustomerID], [SaleDate]));