CREATE TABLE [Sales].[CurrencyRate] (
    [CurrencyRateID]   INT       NULL,
    [CurrencyRateDate] DATETIME  NULL,
    [FromCurrencyCode] NCHAR (3) NULL,
    [ToCurrencyCode]   NCHAR (3) NULL,
    [AverageRate]      MONEY     NULL,
    [EndOfDayRate]     MONEY     NULL,
    [ModifiedDate]     DATETIME  NULL
);


GO

