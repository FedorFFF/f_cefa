CREATE TABLE [HumanResources].[Employee] (
    [BusinessEntityID]  INT              NULL,
    [NationalIDNumber]  NVARCHAR (15)    NULL,
    [LoginID]           NVARCHAR (256)   NULL,
    [OrganizationNode]  NVARCHAR (892)   NULL,
    [OrganizationLevel] SMALLINT         NULL,
    [JobTitle]          NVARCHAR (50)    NULL,
    [BirthDate]         DATE             NULL,
    [MaritalStatus]     NCHAR (1)        NULL,
    [Gender]            NCHAR (1)        NULL,
    [HireDate]          DATE             NULL,
    [SalariedFlag]      BIT              NULL,
    [VacationHours]     SMALLINT         NULL,
    [SickLeaveHours]    SMALLINT         NULL,
    [CurrentFlag]       BIT              NULL,
    [rowguid]           UNIQUEIDENTIFIER NULL,
    [ModifiedDate]      DATETIME         NULL
);


GO

