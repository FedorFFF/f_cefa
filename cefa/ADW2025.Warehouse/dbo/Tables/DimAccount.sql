CREATE TABLE [dbo].[DimAccount] (

	[AccountKey] int NOT NULL, 
	[ParentAccountKey] int NULL, 
	[AccountCodeAlternateKey] int NULL, 
	[ParentAccountCodeAlternateKey] int NULL, 
	[AccountDescription] varchar(100) NULL, 
	[AccountType] varchar(100) NULL, 
	[Operator] varchar(100) NULL, 
	[CustomMembers] varchar(600) NULL, 
	[ValueType] varchar(100) NULL, 
	[CustomMemberOptions] varchar(400) NULL
);