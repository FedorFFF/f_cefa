CREATE TABLE [dbo].[FactAdditionalInternationalProductDescription] (

	[ProductKey] int NOT NULL, 
	[CultureName] varchar(100) NOT NULL, 
	[ProductDescription] varchar(max) NOT NULL
);


GO
ALTER TABLE [dbo].[FactAdditionalInternationalProductDescription] ADD CONSTRAINT PK_FactAdditionalInternationalProductDescription_ProductKey_CultureName primary key NONCLUSTERED ([ProductKey], [CultureName]);