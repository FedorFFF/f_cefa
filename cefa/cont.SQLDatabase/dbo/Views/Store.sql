

CREATE   VIEW dbo.Store AS
SELECT 
    StoreKey,
    StoreCode AS [Store Code],
    CountryName AS [Country],
    [State],
    [Description] AS [Name],
    SquareMeters AS [Square Meters],
    OpenDate AS [Open Date],
    CloseDate AS [Close Date],
    [Status]
FROM
    [Data].Store

GO

