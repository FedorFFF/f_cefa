CREATE TABLE [dbo].[DimOrganization] (

	[OrganizationKey] int NOT NULL, 
	[ParentOrganizationKey] int NULL, 
	[PercentageOfOwnership] varchar(32) NULL, 
	[OrganizationName] varchar(100) NULL, 
	[CurrencyKey] int NULL
);


GO
ALTER TABLE [dbo].[DimOrganization] ADD CONSTRAINT FK_DimOrganization_DimCurrency FOREIGN KEY ([CurrencyKey]) REFERENCES [dbo].[DimCurrency]([CurrencyKey]);