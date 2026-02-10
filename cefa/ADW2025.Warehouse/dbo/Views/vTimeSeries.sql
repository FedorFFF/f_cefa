-- Auto Generated (Do not modify) 3DAE9A92D8D648BD98F1813152066FFEB0DB4689F67DF79516651F9FFF2CEA2F
CREATE VIEW [dbo].[vTimeSeries]
AS
SELECT   CASE [Model] WHEN 'Mountain-100' THEN 'M200' WHEN 'Road-150' THEN 'R250' WHEN 'Road-650' THEN 'R750' WHEN 'Touring-1000' THEN 'T1000' ELSE LEFT([Model], 1) + RIGHT([Model], 3) END + ' ' + [Region] AS [ModelRegion],
         (CONVERT (INT, [CalendarYear]) * 100) + CONVERT (INT, [Month]) AS [TimeIndex],
         Sum([Quantity]) AS [Quantity],
         Sum([Amount]) AS [Amount],
         CalendarYear,
         [Month],
         [dbo].[udfBuildISO8601Date]([CalendarYear], [Month], 25) AS ReportingDate
FROM     [dbo].[vDMPrep]
WHERE    [Model] IN ('Mountain-100', 'Mountain-200', 'Road-150', 'Road-250', 'Road-650', 'Road-750', 'Touring-1000')
GROUP BY CASE [Model] WHEN 'Mountain-100' THEN 'M200' WHEN 'Road-150' THEN 'R250' WHEN 'Road-650' THEN 'R750' WHEN 'Touring-1000' THEN 'T1000' ELSE LEFT(Model, 1) + RIGHT(Model, 3) END + ' ' + [Region], (CONVERT (INT, [CalendarYear]) * 100) + CONVERT (INT, [Month]), CalendarYear, [Month], [dbo].[udfBuildISO8601Date]([CalendarYear], [Month], 25);