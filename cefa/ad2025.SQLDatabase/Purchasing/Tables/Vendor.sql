CREATE TABLE [Purchasing].[Vendor] (
    [BusinessEntityID]        INT             NULL,
    [AccountNumber]           NVARCHAR (15)   NULL,
    [Name]                    NVARCHAR (50)   NULL,
    [CreditRating]            TINYINT         NULL,
    [PreferredVendorStatus]   BIT             NULL,
    [ActiveFlag]              BIT             NULL,
    [PurchasingWebServiceURL] NVARCHAR (1024) NULL,
    [ModifiedDate]            DATETIME        NULL
);


GO

