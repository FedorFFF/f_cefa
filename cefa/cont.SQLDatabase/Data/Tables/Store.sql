CREATE TABLE [Data].[Store] (
    [StoreKey]     INT            NOT NULL,
    [StoreCode]    INT            NOT NULL,
    [GeoAreaKey]   INT            NOT NULL,
    [CountryCode]  NVARCHAR (50)  NULL,
    [CountryName]  NVARCHAR (50)  NULL,
    [State]        NVARCHAR (100) NULL,
    [OpenDate]     DATE           NULL,
    [CloseDate]    DATE           NULL,
    [Description]  NVARCHAR (100) NULL,
    [SquareMeters] INT            NULL,
    [Status]       NVARCHAR (50)  NULL,
    CONSTRAINT [PK_Store] PRIMARY KEY CLUSTERED ([StoreKey] ASC)
);


GO

