CREATE TABLE [stg].[fact_1] (

	[product_num] int NOT NULL, 
	[dat_order] date NOT NULL, 
	[dat_ship] date NULL, 
	[dat_delivery] date NULL, 
	[qty] int NOT NULL, 
	[price_unit] decimal(18,2) NULL, 
	[sum_total] decimal(18,2) NULL, 
	[sum_discount] decimal(18,2) NULL, 
	[perc_margin] decimal(18,4) NULL
);