CREATE TABLE [dbo].[dim_product] (

	[product_id] bigint NOT NULL, 
	[product_num] int NOT NULL, 
	[product_name] varchar(500) NULL, 
	[category] varchar(255) NULL, 
	[brand] varchar(255) NULL, 
	[price] decimal(18,2) NULL, 
	[hash_diff] varbinary(32) NULL, 
	[valid_from] datetime2(0) NOT NULL, 
	[valid_to] datetime2(0) NOT NULL, 
	[is_current] bit NOT NULL, 
	[is_deleted] bit NOT NULL
);


GO
ALTER TABLE [dbo].[dim_product] ADD CONSTRAINT pk_dim_product primary key NONCLUSTERED ([product_id]);