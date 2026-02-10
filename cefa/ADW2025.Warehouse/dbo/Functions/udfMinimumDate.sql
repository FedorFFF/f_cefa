--Auto fix: Convert column datatype DateTime to DateTime2(6). Originally in line 2, column 8.
--Auto fix: Convert column datatype DateTime to DateTime2(6). Originally in line 3, column 8.
--Auto fix: Convert column datatype DateTime to DateTime2(6). Originally in line 4, column 11.
--Auto fix: Convert column datatype DateTime to DateTime2(6). Originally in line 7, column 16.

CREATE FUNCTION [dbo].[udfMinimumDate]
(@x DATETIME2 (6), @y DATETIME2 (6))
RETURNS DATETIME2 (6)
AS
BEGIN
    DECLARE @z AS DATETIME2 (6);
    IF @x <= @y
        SET @z = @x;
    ELSE
        SET @z = @y;
    RETURN (@z);
END;