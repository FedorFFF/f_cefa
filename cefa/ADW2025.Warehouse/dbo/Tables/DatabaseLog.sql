CREATE TABLE [dbo].[DatabaseLog] (

	[DatabaseLogID] int NOT NULL, 
	[PostTime] datetime2(6) NOT NULL, 
	[DatabaseUser] varchar(50) NOT NULL, 
	[Event] varchar(50) NOT NULL, 
	[Schema] varchar(50) NULL, 
	[Object] varchar(50) NULL, 
	[TSQL] varchar(max) NOT NULL, 
	[XmlEvent] varchar(max) NULL
);


GO
ALTER TABLE [dbo].[DatabaseLog] ADD CONSTRAINT PK_DatabaseLog_DatabaseLogID primary key NONCLUSTERED ([DatabaseLogID]);