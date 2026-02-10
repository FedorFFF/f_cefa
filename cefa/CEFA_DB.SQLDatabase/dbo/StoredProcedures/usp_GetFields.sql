--dbo.usp_GetFields
CREATE   PROCEDURE dbo.usp_GetFields
    @SchemaName NVARCHAR(128),
    @TableName NVARCHAR(128)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @FullTableName NVARCHAR(256) = @SchemaName + '.' + @TableName;

    SELECT STRING_AGG(CAST(name AS VARCHAR(MAX)), ', ') AS ColumnsList
    FROM sys.columns 
    WHERE object_id = OBJECT_ID(@FullTableName);
END;

GO

