CREATE TABLE [Purchasing].[PurchaseOrderDetail] (
    [PurchaseOrderID]       INT            NULL,
    [PurchaseOrderDetailID] INT            NULL,
    [DueDate]               DATETIME       NULL,
    [OrderQty]              SMALLINT       NULL,
    [ProductID]             INT            NULL,
    [UnitPrice]             MONEY          NULL,
    [LineTotal]             MONEY          NULL,
    [ReceivedQty]           DECIMAL (8, 2) NULL,
    [RejectedQty]           DECIMAL (8, 2) NULL,
    [StockedQty]            DECIMAL (9, 2) NULL,
    [ModifiedDate]          DATETIME       NULL
);


GO

