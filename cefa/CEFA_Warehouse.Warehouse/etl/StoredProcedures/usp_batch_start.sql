/*
*********************************************************************************
ETL FRAMEWORK | VERSION R 0.6
OBJECT:      etl.usp_batch_start
PARAMS:      @debug = 1 (включает вывод PRINT при ретраях и столбец в SELECT)
*********************************************************************************
*/
CREATE   PROCEDURE etl.usp_batch_start
      @process_name    VARCHAR(500)
    , @stage_name      VARCHAR(500)
    , @sf_user_id      VARCHAR(500) = NULL
    , @pipeline_run_id VARCHAR(500) = NULL
    , @debug           BIT          = 0
    , @new_batch_id    BIGINT       = NULL OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    -- Авто-определение пользователя (@@username / SYSTEM_USER)
    SET @sf_user_id = ISNULL(@sf_user_id, CAST(SYSTEM_USER AS VARCHAR(500)));

    DECLARE @success BIT = 0;
    DECLARE @retry_count INT = 0;
    DECLARE @max_retries INT = 20;
    DECLARE @err_code INT = 0;

    WHILE @success = 0 AND @retry_count < @max_retries
    BEGIN
        BEGIN TRY
            BEGIN TRANSACTION;

                -- 1. СЕМАФОР
                UPDATE etl.lock 
                SET   dtm_lock     = CAST(SYSDATETIME() AS DATETIME2(0))
                    , process_name = @process_name
                    , num_session  = CAST(@@SPID AS INT)
                WHERE lock_id = 1;

                -- 2. ГЕНЕРАЦИЯ ID
                SELECT @new_batch_id = ISNULL(MAX(sf_batch_id), 0) + 1 
                FROM etl.batches;

                -- 3. РЕГИСТРАЦИЯ БАТЧА
                INSERT INTO etl.batches (
                      sf_batch_id
                    , process_name
                    , stage_name
                    , batch_status
                    , is_success
                    , dtm_start
                    , sf_user_id
                    , pipeline_run_id
                )
                VALUES (
                      @new_batch_id
                    , @process_name
                    , @stage_name
                    , 0
                    , 0
                    , CAST(SYSDATETIME() AS DATETIME2(0))
                    , @sf_user_id
                    , @pipeline_run_id
                );

                -- 4. ОБНОВЛЕНИЕ МОНИТОРА
                UPDATE etl.lock SET last_batch_id = @new_batch_id WHERE lock_id = 1;

            COMMIT TRANSACTION;
            
            SET @success = 1;

        END TRY
        BEGIN CATCH
            SET @err_code = @@ERROR;
            IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

            IF @debug = 1
                PRINT 'Retry ' + CAST(@retry_count AS VARCHAR) + ' | Error ' + CAST(@err_code AS VARCHAR);

            SET @retry_count = @retry_count + 1;
            WAITFOR DELAY '00:00:00.200'; 
        END CATCH
    END

    -- ФИНАЛЬНЫЙ ПАСПОРТ (Теперь с колонкой debug)
    SELECT 
          @new_batch_id AS [batch_id]
        , @@SPID        AS [session_id]
        , @sf_user_id   AS [user_id]
        , @@TRANCOUNT   AS [trancount]
        , @process_name AS [process_name]
        , @debug        AS [debug];

    IF @success = 0
    BEGIN
        RAISERROR('Critical Error: Failed after %d retries. Last Err: %d', 16, 1, @max_retries, @err_code);
    END
END;