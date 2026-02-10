CREATE TABLE [Production].[vProductModelInstructions] (
    [ProductModelID] INT              NULL,
    [Name]           NVARCHAR (50)    NULL,
    [Instructions]   NVARCHAR (MAX)   NULL,
    [LocationID]     INT              NULL,
    [SetupHours]     DECIMAL (9, 4)   NULL,
    [MachineHours]   DECIMAL (9, 4)   NULL,
    [LaborHours]     DECIMAL (9, 4)   NULL,
    [LotSize]        INT              NULL,
    [Step]           NVARCHAR (1024)  NULL,
    [rowguid]        UNIQUEIDENTIFIER NULL,
    [ModifiedDate]   DATETIME         NULL
);


GO

