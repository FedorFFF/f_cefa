CREATE FUNCTION [dbo].[udfTwoDigitZeroFill]
(@number INT)
RETURNS CHAR (2)
AS
BEGIN
    DECLARE @result AS CHAR (2);
    IF @number > 9
        SET @result = CONVERT (CHAR (2), @number);
    ELSE
        SET @result = CONVERT (CHAR (2), '0' + CONVERT (VARCHAR, @number));
    RETURN @result;
END;