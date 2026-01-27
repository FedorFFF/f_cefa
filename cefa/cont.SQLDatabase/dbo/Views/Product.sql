

CREATE   VIEW dbo.Product AS
	SELECT
		ProductKey,
		ProductCode AS [Product Code],
		ProductName AS [Product Name],
		[Manufacturer],
		[Brand],
		[Color],
		WeightUnit AS [Weight Unit Measure],
		[Weight],
		Cost AS [Unit Cost],
		Price AS [Unit Price],
		SubcategoryKey AS [Subcategory Code],
		SubCategoryName AS [Subcategory],
		CategoryKey AS [Category Code],
		CategoryName AS [Category]
	FROM [Data].Product

GO

