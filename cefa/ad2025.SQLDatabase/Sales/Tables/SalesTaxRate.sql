CREATE TABLE [Sales].[SalesTaxRate] (
    [SalesTaxRateID]  INT              NULL,
    [StateProvinceID] INT              NULL,
    [TaxType]         TINYINT          NULL,
    [TaxRate]         SMALLMONEY       NULL,
    [Name]            NVARCHAR (50)    NULL,
    [rowguid]         UNIQUEIDENTIFIER NULL,
    [ModifiedDate]    DATETIME         NULL
);


GO

