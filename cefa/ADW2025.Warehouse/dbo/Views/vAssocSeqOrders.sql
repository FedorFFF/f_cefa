-- Auto Generated (Do not modify) 60E44B404D26D1E463B5D34FDF0DAB7AD19831B4EA5FC55950AA95257C2CDD6B
CREATE VIEW [dbo].[vAssocSeqOrders]
AS
SELECT DISTINCT OrderNumber,
                CustomerKey,
                Region,
                IncomeGroup
FROM   dbo.vDMPrep
WHERE  (FiscalYear = '2013');