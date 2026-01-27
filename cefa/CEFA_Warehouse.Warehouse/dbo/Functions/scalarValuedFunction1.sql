CREATE FUNCTION [dbo].[scalarValuedFunction1] (
	@param1 INT,
	@param2 INT
)
RETURNS INT AS BEGIN RETURN
	@param1 + @param2
END