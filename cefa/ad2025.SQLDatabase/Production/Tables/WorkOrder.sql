CREATE TABLE [Production].[WorkOrder] (
    [WorkOrderID]   INT      NULL,
    [ProductID]     INT      NULL,
    [OrderQty]      INT      NULL,
    [StockedQty]    INT      NULL,
    [ScrappedQty]   SMALLINT NULL,
    [StartDate]     DATETIME NULL,
    [EndDate]       DATETIME NULL,
    [DueDate]       DATETIME NULL,
    [ScrapReasonID] SMALLINT NULL,
    [ModifiedDate]  DATETIME NULL
);


GO

