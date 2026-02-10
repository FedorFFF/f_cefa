--Auto fix: Convert column datatype DateTime to DateTime2(6). Originally in line 8, column 9.
--Auto fix: Convert column datatype DateTime to DateTime2(6). Originally in line 13, column 9.

CREATE FUNCTION [dbo].[udfBuildISO8601Date]
(@year INT, @month INT, @day INT)
RETURNS DATETIME2 (6)
AS
BEGIN
    RETURN CAST (CONVERT (VARCHAR, @year) + '-' + [dbo].[udfTwoDigitZeroFill](@month) + '-' + [dbo].[udfTwoDigitZeroFill](@day) + 'T00:00:00' AS DATETIME2 (6));
END;