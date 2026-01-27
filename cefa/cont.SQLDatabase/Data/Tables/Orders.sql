CREATE TABLE [Data].[Orders] (
    [OrderKey]     BIGINT       NOT NULL,
    [CustomerKey]  INT          NOT NULL,
    [StoreKey]     INT          NOT NULL,
    [OrderDate]    DATE         NOT NULL,
    [DeliveryDate] DATE         NOT NULL,
    [CurrencyCode] NVARCHAR (5) NOT NULL,
    CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED ([OrderKey] ASC),
    CONSTRAINT [FK_Orders_Customers] FOREIGN KEY ([CustomerKey]) REFERENCES [Data].[Customer] ([CustomerKey]),
    CONSTRAINT [FK_Orders_Stores] FOREIGN KEY ([StoreKey]) REFERENCES [Data].[Store] ([StoreKey])
);


GO

CREATE NONCLUSTERED INDEX [IX_Orders_CustomerKey]
    ON [Data].[Orders]([CustomerKey] ASC);


GO

CREATE NONCLUSTERED INDEX [IX_Orders_StoreKey]
    ON [Data].[Orders]([StoreKey] ASC);


GO

