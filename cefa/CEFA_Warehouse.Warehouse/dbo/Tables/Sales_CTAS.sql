CREATE TABLE [dbo].[Sales_CTAS] (

	[SaleID] int NULL, 
	[CustomerID] int NULL, 
	[SaleDate] date NULL, 
	[Amount] decimal(10,2) NULL
)
 WITH (CLUSTER BY([SaleDate]));