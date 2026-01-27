CREATE TABLE [Data].[OrderRows] (
    [OrderKey]   BIGINT NOT NULL,
    [LineNumber] INT    NOT NULL,
    [ProductKey] INT    NOT NULL,
    [Quantity]   INT    NOT NULL,
    [UnitPrice]  MONEY  NOT NULL,
    [NetPrice]   MONEY  NOT NULL,
    [UnitCost]   MONEY  NOT NULL,
    CONSTRAINT [PK_OrderRows] PRIMARY KEY CLUSTERED ([OrderKey] ASC, [LineNumber] ASC),
    CONSTRAINT [FK_OrderRows_Orders] FOREIGN KEY ([OrderKey]) REFERENCES [Data].[Orders] ([OrderKey]),
    CONSTRAINT [FK_OrderRows_Products] FOREIGN KEY ([ProductKey]) REFERENCES [Data].[Product] ([ProductKey])
);


GO

CREATE NONCLUSTERED INDEX [IX_OrderRows_OrderKey]
    ON [Data].[OrderRows]([OrderKey] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_OrderRows_ProductKey]
    ON [Data].[OrderRows]([ProductKey] ASC);


GO

