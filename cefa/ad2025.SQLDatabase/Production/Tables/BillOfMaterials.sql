CREATE TABLE [Production].[BillOfMaterials] (
    [BillOfMaterialsID] INT            NULL,
    [ProductAssemblyID] INT            NULL,
    [ComponentID]       INT            NULL,
    [StartDate]         DATETIME       NULL,
    [EndDate]           DATETIME       NULL,
    [UnitMeasureCode]   NCHAR (3)      NULL,
    [BOMLevel]          SMALLINT       NULL,
    [PerAssemblyQty]    DECIMAL (8, 2) NULL,
    [ModifiedDate]      DATETIME       NULL
);


GO

