CREATE TABLE [dbo].[PK_TEST] (
    [ProductID]          INT NOT NULL,
    [ComponentID]        INT NULL,
    [SupplierID]         INT NULL,
    [SupplierLocationID] INT NULL,
    [QuantityOnHand]     INT NULL,
    PRIMARY KEY CLUSTERED ([ProductID] ASC)
);


GO

