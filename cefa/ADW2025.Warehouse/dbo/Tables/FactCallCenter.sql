CREATE TABLE [dbo].[FactCallCenter] (

	[FactCallCenterID] int NOT NULL, 
	[DateKey] int NOT NULL, 
	[WageType] varchar(30) NOT NULL, 
	[Shift] varchar(40) NOT NULL, 
	[LevelOneOperators] smallint NOT NULL, 
	[LevelTwoOperators] smallint NOT NULL, 
	[TotalOperators] smallint NOT NULL, 
	[Calls] int NOT NULL, 
	[AutomaticResponses] int NOT NULL, 
	[Orders] int NOT NULL, 
	[IssuesRaised] smallint NOT NULL, 
	[AverageTimePerIssue] smallint NOT NULL, 
	[ServiceGrade] float NOT NULL, 
	[Date] datetime2(6) NULL
);


GO
ALTER TABLE [dbo].[FactCallCenter] ADD CONSTRAINT AK_FactCallCenter_DateKey_Shift unique NONCLUSTERED ([DateKey], [Shift]);
GO
ALTER TABLE [dbo].[FactCallCenter] ADD CONSTRAINT PK_FactCallCenter_FactCallCenterID primary key NONCLUSTERED ([FactCallCenterID]);
GO
ALTER TABLE [dbo].[FactCallCenter] ADD CONSTRAINT FK_FactCallCenter_DimDate FOREIGN KEY ([DateKey]) REFERENCES [dbo].[DimDate]([DateKey]);