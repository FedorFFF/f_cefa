CREATE EXTERNAL DATA SOURCE [OneLakeStorage]
    WITH (
    TYPE = BLOB_STORAGE,
    LOCATION = N'https://onelake.dfs.fabric.microsoft.com/cf4d96eb-99fe-401a-942b-9078f654f7c2/872e97b5-207d-421c-8846-4d8b23c80f2d',
    CREDENTIAL = [OneLakeCredential]
    );


GO

