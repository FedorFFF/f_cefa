CREATE TABLE [etl].[numbers] (

	[id] int NOT NULL
);


GO
ALTER TABLE [etl].[numbers] ADD CONSTRAINT pk_numbers primary key NONCLUSTERED ([id]);