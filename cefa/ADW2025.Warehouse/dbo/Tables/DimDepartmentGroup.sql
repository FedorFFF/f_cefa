CREATE TABLE [dbo].[DimDepartmentGroup] (

	[DepartmentGroupKey] int NOT NULL, 
	[ParentDepartmentGroupKey] int NULL, 
	[DepartmentGroupName] varchar(100) NULL
);