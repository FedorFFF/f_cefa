-- Auto Generated (Do not modify) A752A8886B91C90DE352EFF3FB81ABAE718643422E07214412030AF9D6FE02E6
CREATE VIEW [dbo].[vDMPrep]
AS
SELECT pc.[EnglishProductCategoryName],
       COALESCE (p.[ModelName], p.[EnglishProductName]) AS [Model],
       c.[CustomerKey],
       s.[SalesTerritoryGroup] AS [Region],
       CASE WHEN Month(GetDate()) < Month(c.[BirthDate]) THEN DateDiff(yy, c.[BirthDate], GetDate()) - 1 WHEN Month(GetDate()) = Month(c.[BirthDate])
                                                                                                              AND Day(GetDate()) < Day(c.[BirthDate]) THEN DateDiff(yy, c.[BirthDate], GetDate()) - 1 ELSE DateDiff(yy, c.[BirthDate], GetDate()) END AS [Age],
       CASE WHEN c.[YearlyIncome] < 40000 THEN 'Low' WHEN c.[YearlyIncome] > 60000 THEN 'High' ELSE 'Moderate' END AS [IncomeGroup],
       d.[CalendarYear],
       d.[FiscalYear],
       d.[MonthNumberOfYear] AS [Month],
       f.[SalesOrderNumber] AS [OrderNumber],
       f.SalesOrderLineNumber AS LineNumber,
       f.OrderQuantity AS Quantity,
       f.ExtendedAmount AS Amount
FROM   [dbo].[FactInternetSales] AS f
       INNER JOIN
       [dbo].[DimDate] AS d
       ON f.[OrderDateKey] = d.[DateKey]
       INNER JOIN
       [dbo].[DimProduct] AS p
       ON f.[ProductKey] = p.[ProductKey]
       INNER JOIN
       [dbo].[DimProductSubcategory] AS psc
       ON p.[ProductSubcategoryKey] = psc.[ProductSubcategoryKey]
       INNER JOIN
       [dbo].[DimProductCategory] AS pc
       ON psc.[ProductCategoryKey] = pc.[ProductCategoryKey]
       INNER JOIN
       [dbo].[DimCustomer] AS c
       ON f.[CustomerKey] = c.[CustomerKey]
       INNER JOIN
       [dbo].[DimGeography] AS g
       ON c.[GeographyKey] = g.[GeographyKey]
       INNER JOIN
       [dbo].[DimSalesTerritory] AS s
       ON g.[SalesTerritoryKey] = s.[SalesTerritoryKey];