CREATE TABLE [dbo].[covid_optimized] (

	[id] int NULL, 
	[updated] date NULL, 
	[confirmed] int NULL, 
	[confirmed_change] float NULL, 
	[deaths] float NULL, 
	[iso2] varchar(5) NULL, 
	[iso3] varchar(5) NULL, 
	[country_region] varchar(100) NULL, 
	[admin_region_1] varchar(100) NULL, 
	[load_time] datetime2(6) NULL
);