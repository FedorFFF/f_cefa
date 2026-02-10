CREATE TABLE [dbo].[ProspectiveBuyer] (

	[ProspectiveBuyerKey] int NOT NULL, 
	[ProspectAlternateKey] varchar(30) NULL, 
	[FirstName] varchar(100) NULL, 
	[MiddleName] varchar(100) NULL, 
	[LastName] varchar(100) NULL, 
	[BirthDate] datetime2(6) NULL, 
	[MaritalStatus] varchar(1) NULL, 
	[Gender] varchar(2) NULL, 
	[EmailAddress] varchar(100) NULL, 
	[YearlyIncome] decimal(18,4) NULL, 
	[TotalChildren] int NULL, 
	[NumberChildrenAtHome] int NULL, 
	[Education] varchar(80) NULL, 
	[Occupation] varchar(200) NULL, 
	[HouseOwnerFlag] varchar(1) NULL, 
	[NumberCarsOwned] int NULL, 
	[AddressLine1] varchar(240) NULL, 
	[AddressLine2] varchar(240) NULL, 
	[City] varchar(60) NULL, 
	[StateProvinceCode] varchar(6) NULL, 
	[PostalCode] varchar(30) NULL, 
	[Phone] varchar(40) NULL, 
	[Salutation] varchar(16) NULL, 
	[Unknown] int NULL
);


GO
ALTER TABLE [dbo].[ProspectiveBuyer] ADD CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey primary key NONCLUSTERED ([ProspectiveBuyerKey]);