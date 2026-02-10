CREATE TABLE [dbo].[DimScenario] (

	[ScenarioKey] int NOT NULL, 
	[ScenarioName] varchar(100) NULL
);


GO
ALTER TABLE [dbo].[DimScenario] ADD CONSTRAINT PK_DimScenario primary key NONCLUSTERED ([ScenarioKey]);