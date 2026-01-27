
CREATE   VIEW dbo.Date AS
    SELECT 
      [Date], 
      -- [DateKey],  -- We do not import DateKey in the view
      [Year], 
      YearQuarter AS [Year Quarter], 
      YearQuarterNumber AS [Year Quarter Number], 
      [Quarter], 
      YearMonth AS [Year Month], 
      YearMonthShort AS [Year Month Short], 
      YearMonthNumber AS [Year Month Number], 
      [Month], 
      MonthShort AS [Month Short], 
      MonthNumber AS [Month Number], 
      [DayofWeek] AS [Day of Week], 
      DayofWeekShort AS [Day of Week Short], 
      DayofWeekNumber AS [Day of Week Number], 
      WorkingDay AS [Working Day], 
      WorkingDayNumber AS [Working Day Number] 
    FROM 
      [Data].[Date]

GO

