CREATE TABLE [Data].[Date] (
    [Date]              DATE          NOT NULL,
    [DateKey]           NVARCHAR (50) NOT NULL,
    [Year]              INT           NOT NULL,
    [YearQuarter]       NVARCHAR (30) NOT NULL,
    [YearQuarterNumber] INT           NOT NULL,
    [Quarter]           NVARCHAR (2)  NOT NULL,
    [YearMonth]         NVARCHAR (30) NOT NULL,
    [YearMonthShort]    NVARCHAR (30) NOT NULL,
    [YearMonthNumber]   INT           NOT NULL,
    [Month]             NVARCHAR (30) NOT NULL,
    [MonthShort]        NVARCHAR (30) NOT NULL,
    [MonthNumber]       INT           NOT NULL,
    [DayofWeek]         NVARCHAR (30) NOT NULL,
    [DayofWeekShort]    NVARCHAR (30) NOT NULL,
    [DayofWeekNumber]   INT           NOT NULL,
    [WorkingDay]        BIT           NOT NULL,
    [WorkingDayNumber]  INT           NOT NULL,
    CONSTRAINT [PK_Date] PRIMARY KEY CLUSTERED ([DateKey] ASC)
);


GO

