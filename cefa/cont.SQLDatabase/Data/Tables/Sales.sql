CREATE TABLE [Data].[Sales] (
    [OrderKey]     BIGINT       NOT NULL,
    [LineNumber]   INT          NOT NULL,
    [OrderDate]    DATE         NOT NULL,
    [DeliveryDate] DATE         NOT NULL,
    [CustomerKey]  INT          NOT NULL,
    [StoreKey]     INT          NOT NULL,
    [ProductKey]   INT          NOT NULL,
    [Quantity]     INT          NOT NULL,
    [UnitPrice]    MONEY        NOT NULL,
    [NetPrice]     MONEY        NOT NULL,
    [UnitCost]     MONEY        NOT NULL,
    [CurrencyCode] NVARCHAR (5) NOT NULL,
    [ExchangeRate] FLOAT (53)   NOT NULL,
    CONSTRAINT [PK_Sales] PRIMARY KEY CLUSTERED ([OrderKey] ASC, [LineNumber] ASC),
    CONSTRAINT [FK_Sales_Customers] FOREIGN KEY ([CustomerKey]) REFERENCES [Data].[Customer] ([CustomerKey]),
    CONSTRAINT [FK_Sales_Products] FOREIGN KEY ([ProductKey]) REFERENCES [Data].[Product] ([ProductKey]),
    CONSTRAINT [FK_Sales_Stores] FOREIGN KEY ([StoreKey]) REFERENCES [Data].[Store] ([StoreKey])
);


GO

CREATE NONCLUSTERED INDEX [IX_Sales_CustomerKey]
    ON [Data].[Sales]([CustomerKey] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_Sales_ProductKey]
    ON [Data].[Sales]([ProductKey] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_Sales_StoreKey]
    ON [Data].[Sales]([StoreKey] ASC);


GO

