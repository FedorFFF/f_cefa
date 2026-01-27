CREATE TABLE [dbo].[Sales_TEMP] (

	[SaleID] int NULL, 
	[CustomerID] int NULL, 
	[SaleDate] date NULL, 
	[Amount] decimal(10,2) NULL
)
 WITH (CLUSTER BY([SaleDate]));