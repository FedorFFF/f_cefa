CREATE TABLE [Production].[TransactionHistoryArchive] (
    [TransactionID]        INT       NULL,
    [ProductID]            INT       NULL,
    [ReferenceOrderID]     INT       NULL,
    [ReferenceOrderLineID] INT       NULL,
    [TransactionDate]      DATETIME  NULL,
    [TransactionType]      NCHAR (1) NULL,
    [Quantity]             INT       NULL,
    [ActualCost]           MONEY     NULL,
    [ModifiedDate]         DATETIME  NULL
);


GO

