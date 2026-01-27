-- Auto Generated (Do not modify) 21C3B71BD4C65C707072B043184CE1CAA5CAC9CA92BB59CA801A21265A181267
- Auto Generated (Do not modify) 21C3B71BD4C65C707072B043184CE1CAA5CAC9CA92BB59CA801A21265A181267
CREATE   VIEW lnd.vw_dock_spec_clean AS
SELECT 
     record_type
    ,docket_num
    ,doc_spec
    ,spec_time
    -- Конвертируем типы на лету, чтобы проверить валидность данных
    ,TRY_CAST(dock_cnt AS INT) as dock_cnt
    ,TRY_CAST(REPLACE(dock_sum, ',', '.') AS DECIMAL(18,2)) as dock_sum
    ,TRY_CAST(continuance_count AS INT) as continuance_count
    ,TRY_CAST(last_action_date AS DATE) as last_action_date
    ,TRY_CAST(system_ts AS DATETIME2) as system_ts
    ,sf_batch_id
    ,sf_src_file_name
FROM lnd.dock_spec
WHERE 
    -- 1. Убираем "огрызки" (строки, разорванные переносом строки)
    system_ts IS NOT NULL 
    
    -- 2. Убираем "сдвиги" (где из-за лишних '|' в числовую колонку попал текст)
    AND TRY_CAST(dock_cnt AS INT) IS NOT NULL
    
    -- 3. Убираем мусорные записи по бизнес-логике (например, слишком короткие коды)
    AND LEN(record_type) > 1
    
    -- 4. Исключаем строки, которые мы пометили как ошибки в тесте
    --AND record_type NOT LIKE 'ERR_%';