CREATE TABLE [Person].[Person] (
    [BusinessEntityID]      INT              NULL,
    [PersonType]            NCHAR (2)        NULL,
    [NameStyle]             BIT              NULL,
    [Title]                 NVARCHAR (8)     NULL,
    [FirstName]             NVARCHAR (50)    NULL,
    [MiddleName]            NVARCHAR (50)    NULL,
    [LastName]              NVARCHAR (50)    NULL,
    [Suffix]                NVARCHAR (10)    NULL,
    [EmailPromotion]        INT              NULL,
    [AdditionalContactInfo] VARCHAR (MAX)    NULL,
    [Demographics]          VARCHAR (MAX)    NULL,
    [rowguid]               UNIQUEIDENTIFIER NULL,
    [ModifiedDate]          DATETIME         NULL
);


GO

