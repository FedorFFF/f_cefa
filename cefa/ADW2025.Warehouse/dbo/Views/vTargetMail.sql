-- Auto Generated (Do not modify) 5CE7C8F8DCB1C7E34450203A8B8054DCA8F37862D5D16105B951257ABBD6EB7A
CREATE VIEW [dbo].[vTargetMail]
AS
SELECT c.[CustomerKey],
       c.[GeographyKey],
       c.[CustomerAlternateKey],
       c.[Title],
       c.[FirstName],
       c.[MiddleName],
       c.[LastName],
       c.[NameStyle],
       c.[BirthDate],
       c.[MaritalStatus],
       c.[Suffix],
       c.[Gender],
       c.[EmailAddress],
       c.[YearlyIncome],
       c.[TotalChildren],
       c.[NumberChildrenAtHome],
       c.[EnglishEducation],
       c.[SpanishEducation],
       c.[FrenchEducation],
       c.[EnglishOccupation],
       c.[SpanishOccupation],
       c.[FrenchOccupation],
       c.[HouseOwnerFlag],
       c.[NumberCarsOwned],
       c.[AddressLine1],
       c.[AddressLine2],
       c.[Phone],
       c.[DateFirstPurchase],
       c.[CommuteDistance],
       x.[Region],
       x.[Age],
       CASE x.[Bikes] WHEN 0 THEN 0 ELSE 1 END AS [BikeBuyer]
FROM   [dbo].[DimCustomer] AS c
       INNER JOIN
       (SELECT   [CustomerKey],
                 [Region],
                 [Age],
                 Sum(CASE [EnglishProductCategoryName] WHEN 'Bikes' THEN 1 ELSE 0 END) AS [Bikes]
        FROM     [dbo].[vDMPrep]
        GROUP BY [CustomerKey], [Region], [Age]) AS [x]
       ON c.[CustomerKey] = x.[CustomerKey];