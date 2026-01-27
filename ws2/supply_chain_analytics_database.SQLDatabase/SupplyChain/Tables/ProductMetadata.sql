CREATE TABLE [SupplyChain].[ProductMetadata] (
    [ProductID]  INT  NOT NULL,
    [Attributes] JSON NOT NULL,
    PRIMARY KEY CLUSTERED ([ProductID] ASC)
);


GO

