/*
Test
EXEC dbo.usp_GenerateBulkInsert      @SchemaName = 'etl',      @TableName = 'batches';

*/
CREATE   PROCEDURE dbo.usp_GenerateBulkInsert
    @SchemaName NVARCHAR(128),
    @TableName  NVARCHAR(128),
    @OrderByCol NVARCHAR(128) = NULL 
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @FullTableName NVARCHAR(256) = QUOTENAME(@SchemaName) + '.' + QUOTENAME(@TableName);
    DECLARE @tbl_id INT = OBJECT_ID(@FullTableName, 'U');
    IF @tbl_id IS NULL RETURN;

    -- 1. Сортировка
    IF @OrderByCol IS NULL
    BEGIN
        SELECT TOP 1 @OrderByCol = COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS 
        WHERE TABLE_SCHEMA = @SchemaName AND TABLE_NAME = @TableName ORDER BY ORDINAL_POSITION;
    END

    DECLARE @StrColumns NVARCHAR(MAX) = '';
    DECLARE @StrValues  NVARCHAR(MAX) = '';

    -- 2. Сбор колонок
    SELECT @StrColumns = @StrColumns + QUOTENAME(COLUMN_NAME) + ' ,' 
    FROM INFORMATION_SCHEMA.COLUMNS 
    WHERE TABLE_SCHEMA = @SchemaName AND TABLE_NAME = @TableName 
      AND DATA_TYPE NOT LIKE '%timestamp%'
      AND COLUMNPROPERTY(@tbl_id, COLUMN_NAME, 'IsComputed') = 0
    ORDER BY ORDINAL_POSITION;
    SET @StrColumns = SUBSTRING(@StrColumns, 1, LEN(@StrColumns) - 1);

    -- 3. Сбор значений
    SELECT @StrValues = @StrValues + 
    'ISNULL(CHAR(39) + REPLACE(CAST(' + QUOTENAME(COLUMN_NAME) + ' AS VARCHAR(MAX)), CHAR(39), CHAR(39)+CHAR(39)) + CHAR(39), ''NULL'') + '','' + '
    FROM INFORMATION_SCHEMA.COLUMNS 
    WHERE TABLE_SCHEMA = @SchemaName AND TABLE_NAME = @TableName 
      AND DATA_TYPE NOT LIKE '%timestamp%'
      AND COLUMNPROPERTY(@tbl_id, COLUMN_NAME, 'IsComputed') = 0
    ORDER BY ORDINAL_POSITION;
    SET @StrValues = SUBSTRING(@StrValues, 1, LEN(@StrValues) - 8);

    -- 4. Генерируем ОДИН SQL, который вернет всё вместе без разрывов Fabric
    DECLARE @SqlStr NVARCHAR(MAX) = '
    WITH DataRows AS (
        SELECT 
            '' ('' + ' + @StrValues + ' + '')'' as RowData,
            ROW_NUMBER() OVER (ORDER BY ' + QUOTENAME(@OrderByCol) + ') as RowNum
        FROM ' + @FullTableName + '
    )
    SELECT Result FROM (
        -- Строка с INSERT
        SELECT 0 as Ord, 1 as RowN, ''INSERT INTO ' + @FullTableName + ' ( ' + @StrColumns + ' )'' as Result
        UNION ALL
        -- Строка с VALUES
        SELECT 0, 2, ''VALUES''
        UNION ALL
        -- Строки с данными
        SELECT 1, RowNum, RowData + CASE WHEN RowNum % 1000 = 0 OR RowNum = (SELECT MAX(RowNum) FROM DataRows) THEN '';'' ELSE '','' END
        FROM DataRows
    ) t
    ORDER BY Ord, RowN';

    -- Выполняем один раз — Fabric выдаст один блок данных
    EXEC sp_executesql @SqlStr;
END