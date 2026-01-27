CREATE TABLE [Data].[Product] (
    [ProductKey]      INT            NOT NULL,
    [ProductCode]     NVARCHAR (255) NOT NULL,
    [ProductName]     NVARCHAR (500) NULL,
    [Manufacturer]    NVARCHAR (50)  NULL,
    [Brand]           NVARCHAR (50)  NULL,
    [Color]           NVARCHAR (20)  NULL,
    [WeightUnit]      NVARCHAR (20)  NULL,
    [Weight]          FLOAT (53)     NULL,
    [Cost]            MONEY          NULL,
    [Price]           MONEY          NULL,
    [CategoryKey]     INT            NULL,
    [CategoryName]    NVARCHAR (30)  NULL,
    [SubCategoryKey]  INT            NULL,
    [SubCategoryName] NVARCHAR (50)  NULL,
    CONSTRAINT [PK_TestProduct] PRIMARY KEY CLUSTERED ([ProductKey] ASC)
);


GO

