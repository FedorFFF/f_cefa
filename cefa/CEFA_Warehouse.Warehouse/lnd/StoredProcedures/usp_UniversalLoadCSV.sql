/*
    Procedure: lnd.usp_UniversalLoadCSV (Revision: R 0.71)
    Created:   16.01.2026 (Updated: 19.01.2026)
    Author:    Fiodar.Hulin@leverx.com
    Description: Универсальный загрузчик для Fabric Warehouse (Lightweight Version).
*/
CREATE   PROCEDURE lnd.usp_UniversalLoadCSV
     @FolderURL    VARCHAR(4000) 
    ,@FileName     VARCHAR(1000) 
    ,@TableName    VARCHAR(255)
    ,@ColumnList   VARCHAR(MAX)
    ,@MaxErrors    INT           = 0         -- По умолчанию 0 (строгий режим)
    ,@is_del_old   BIT           = 0        
    ,@debug        BIT           = 1
    ,@FileType     VARCHAR(50)   = 'CSV'
    ,@Terminator   VARCHAR(10)   = '|'
    ,@Encoding     VARCHAR(20)   = 'UTF8'
    ,@RowsLoaded   INT           = NULL OUTPUT  
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @DynamicSQL   VARCHAR(MAX);
    DECLARE @FullPath     VARCHAR(4000);
    DECLARE @ErrorMessage NVARCHAR(MAX);

    -- 1. Путь
    SET @FolderURL = LTRIM(RTRIM(@FolderURL));
    SET @FullPath = CASE 
        WHEN RIGHT(@FolderURL, 1) = '/' THEN @FolderURL + @FileName 
        ELSE @FolderURL + '/' + @FileName 
    END;

    -- 2. Очистка
    IF @is_del_old = 1
    BEGIN
        DECLARE @TruncSQL NVARCHAR(MAX) = CAST('TRUNCATE TABLE ' + @TableName AS NVARCHAR(MAX));
        EXEC sp_executesql @TruncSQL;
    END

    -- 3. COPY INTO
    SET @DynamicSQL = '
    COPY INTO ' + @TableName + ' 
    (
        ' + @ColumnList + '
    )
    FROM ''' + @FullPath + '''
    WITH
    (
         FILE_TYPE = ''' + @FileType + '''
        ,FIELDTERMINATOR = ''' + @Terminator + '''
        ,FIELDQUOTE = '''' 
        ,FIRSTROW = 2
        ,ENCODING = ''' + @Encoding + '''
        ,MAXERRORS = ' + CAST(@MaxErrors AS VARCHAR(20)) + ' 
    );';

    IF @debug = 1 
    BEGIN
        PRINT '-- DEBUG SQL COMMAND:';
        PRINT @DynamicSQL;
        SELECT @DynamicSQL AS DebugSQL;
    END

    -- 4. Выполнение загрузки
    BEGIN TRY
        DECLARE @ExecSQL NVARCHAR(MAX) = CAST(@DynamicSQL AS NVARCHAR(MAX));
        EXEC sp_executesql @ExecSQL;
    END TRY
    BEGIN CATCH
        SET @ErrorMessage = ERROR_MESSAGE();
        SET @RowsLoaded = 0;

        PRINT '!!! LOAD ERROR !!!';
        PRINT @ErrorMessage;
        
        -- Вывод ошибки в SELECT для удобства
        SELECT @ErrorMessage AS Error, @DynamicSQL AS FailedSQL;
        RETURN;
    END CATCH

    -- 5. Метаданные и RowsLoaded
    DECLARE @UpdSQL NVARCHAR(MAX) = CAST('UPDATE ' + @TableName + ' SET sf_src_file_name = @fn WHERE sf_src_file_name IS NULL;' AS NVARCHAR(MAX));
    EXEC sp_executesql @UpdSQL, N'@fn VARCHAR(1000)', @fn = @FileName;
    
    SET @RowsLoaded = @@ROWCOUNT;

    IF @debug = 1
    BEGIN
        PRINT '------------------------------------------------------------';
        PRINT 'SUCCESS: Load process finished.';
        PRINT 'Rows loaded: ' + CAST(ISNULL(@RowsLoaded, 0) AS VARCHAR(20));
        PRINT '------------------------------------------------------------';
    END
END;