CREATE TABLE [Data].[Customer] (
    [CustomerKey]   INT            NOT NULL,
    [GeoAreaKey]    INT            NOT NULL,
    [StartDT]       DATE           NULL,
    [EndDT]         DATE           NULL,
    [Continent]     NVARCHAR (50)  NULL,
    [Gender]        NVARCHAR (10)  NULL,
    [Title]         NVARCHAR (50)  NULL,
    [GivenName]     NVARCHAR (150) NULL,
    [MiddleInitial] NVARCHAR (150) NULL,
    [Surname]       NVARCHAR (150) NULL,
    [StreetAddress] NVARCHAR (150) NULL,
    [City]          NVARCHAR (50)  NULL,
    [State]         NVARCHAR (50)  NULL,
    [StateFull]     NVARCHAR (50)  NULL,
    [ZipCode]       NVARCHAR (50)  NULL,
    [Country]       NVARCHAR (50)  NULL,
    [CountryFull]   NVARCHAR (50)  NULL,
    [Birthday]      DATE           NOT NULL,
    [Age]           INT            NOT NULL,
    [Occupation]    NVARCHAR (100) NULL,
    [Company]       NVARCHAR (50)  NULL,
    [Vehicle]       NVARCHAR (50)  NULL,
    [Latitude]      FLOAT (53)     NOT NULL,
    [Longitude]     FLOAT (53)     NOT NULL,
    CONSTRAINT [PK_Customer] PRIMARY KEY CLUSTERED ([CustomerKey] ASC)
);


GO

