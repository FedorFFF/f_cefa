CREATE TABLE [Purchasing].[PurchaseOrderHeader] (
    [PurchaseOrderID] INT      NULL,
    [RevisionNumber]  TINYINT  NULL,
    [Status]          TINYINT  NULL,
    [EmployeeID]      INT      NULL,
    [VendorID]        INT      NULL,
    [ShipMethodID]    INT      NULL,
    [OrderDate]       DATETIME NULL,
    [ShipDate]        DATETIME NULL,
    [SubTotal]        MONEY    NULL,
    [TaxAmt]          MONEY    NULL,
    [Freight]         MONEY    NULL,
    [TotalDue]        MONEY    NULL,
    [ModifiedDate]    DATETIME NULL
);


GO

