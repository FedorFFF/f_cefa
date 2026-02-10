CREATE TABLE [dbo].[FactProductInventory] (

	[ProductKey] int NOT NULL, 
	[DateKey] int NOT NULL, 
	[MovementDate] date NOT NULL, 
	[UnitCost] decimal(18,4) NOT NULL, 
	[UnitsIn] int NOT NULL, 
	[UnitsOut] int NOT NULL, 
	[UnitsBalance] int NOT NULL
);


GO
ALTER TABLE [dbo].[FactProductInventory] ADD CONSTRAINT FK_FactProductInventory_DimDate FOREIGN KEY ([DateKey]) REFERENCES [dbo].[DimDate]([DateKey]);