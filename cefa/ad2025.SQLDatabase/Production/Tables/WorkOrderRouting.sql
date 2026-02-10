CREATE TABLE [Production].[WorkOrderRouting] (
    [WorkOrderID]        INT            NULL,
    [ProductID]          INT            NULL,
    [OperationSequence]  SMALLINT       NULL,
    [LocationID]         SMALLINT       NULL,
    [ScheduledStartDate] DATETIME       NULL,
    [ScheduledEndDate]   DATETIME       NULL,
    [ActualStartDate]    DATETIME       NULL,
    [ActualEndDate]      DATETIME       NULL,
    [ActualResourceHrs]  DECIMAL (9, 4) NULL,
    [PlannedCost]        MONEY          NULL,
    [ActualCost]         MONEY          NULL,
    [ModifiedDate]       DATETIME       NULL
);


GO

