CREATE TABLE [dbo].[FactSalesQuota] (

	[SalesQuotaKey] int NOT NULL, 
	[EmployeeKey] int NOT NULL, 
	[DateKey] int NOT NULL, 
	[CalendarYear] smallint NOT NULL, 
	[CalendarQuarter] int NOT NULL, 
	[SalesAmountQuota] decimal(18,4) NOT NULL, 
	[Date] datetime2(6) NULL
);


GO
ALTER TABLE [dbo].[FactSalesQuota] ADD CONSTRAINT FK_FactSalesQuota_DimDate FOREIGN KEY ([DateKey]) REFERENCES [dbo].[DimDate]([DateKey]);