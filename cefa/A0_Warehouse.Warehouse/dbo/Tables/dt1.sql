CREATE TABLE [dbo].[dt1] (

	[Id] int NOT NULL, 
	[dt] datetime2(6) NULL, 
	[N1] varchar(255) NULL, 
	[D1] varchar(max) NULL, 
	[Amount] decimal(18,2) NULL, 
	[Quantity] int NULL, 
	[IsActive] bit NULL, 
	[GId] uniqueidentifier NULL, 
	[Score] float NULL
);