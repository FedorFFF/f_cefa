CREATE TABLE [dbo].[DimDate] (

	[DateKey] int NOT NULL, 
	[FullDateAlternateKey] date NOT NULL, 
	[DayNumberOfWeek] int NOT NULL, 
	[EnglishDayNameOfWeek] varchar(20) NOT NULL, 
	[SpanishDayNameOfWeek] varchar(20) NOT NULL, 
	[FrenchDayNameOfWeek] varchar(20) NOT NULL, 
	[DayNumberOfMonth] int NOT NULL, 
	[DayNumberOfYear] smallint NOT NULL, 
	[WeekNumberOfYear] int NOT NULL, 
	[EnglishMonthName] varchar(20) NOT NULL, 
	[SpanishMonthName] varchar(20) NOT NULL, 
	[FrenchMonthName] varchar(20) NOT NULL, 
	[MonthNumberOfYear] int NOT NULL, 
	[CalendarQuarter] int NOT NULL, 
	[CalendarYear] smallint NOT NULL, 
	[CalendarSemester] int NOT NULL, 
	[FiscalQuarter] int NOT NULL, 
	[FiscalYear] smallint NOT NULL, 
	[FiscalSemester] int NOT NULL
);


GO
ALTER TABLE [dbo].[DimDate] ADD CONSTRAINT PK_DimDate_DateKey primary key NONCLUSTERED ([DateKey]);