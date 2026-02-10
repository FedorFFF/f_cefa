CREATE TABLE [Purchasing].[vVendorWithContacts] (
    [BusinessEntityID] INT           NULL,
    [Name]             NVARCHAR (50) NULL,
    [ContactType]      NVARCHAR (50) NULL,
    [Title]            NVARCHAR (8)  NULL,
    [FirstName]        NVARCHAR (50) NULL,
    [MiddleName]       NVARCHAR (50) NULL,
    [LastName]         NVARCHAR (50) NULL,
    [Suffix]           NVARCHAR (10) NULL,
    [PhoneNumber]      NVARCHAR (25) NULL,
    [PhoneNumberType]  NVARCHAR (50) NULL,
    [EmailAddress]     NVARCHAR (50) NULL,
    [EmailPromotion]   INT           NULL
);


GO

