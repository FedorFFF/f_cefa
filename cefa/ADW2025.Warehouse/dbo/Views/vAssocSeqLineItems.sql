-- Auto Generated (Do not modify) 2204D2DC2DA213EC8F08EC00B9982581E9751B67EABF146328AADDF3FA4440C7
CREATE VIEW [dbo].[vAssocSeqLineItems]
AS
SELECT OrderNumber,
       LineNumber,
       Model
FROM   dbo.vDMPrep
WHERE  (FiscalYear = '2013');