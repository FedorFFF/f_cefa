CREATE TABLE [dbo].[covid_csv] (

	[id] bigint NULL, 
	[updated] date NULL, 
	[confirmed] bigint NULL, 
	[confirmed_change] bigint NULL, 
	[deaths] bigint NULL, 
	[deaths_change] bigint NULL, 
	[recovered] bigint NULL, 
	[recovered_change] bigint NULL, 
	[latitude] varchar(max) NULL, 
	[longitude] varchar(max) NULL, 
	[iso2] varchar(max) NULL, 
	[iso3] varchar(max) NULL, 
	[country_region] varchar(max) NULL, 
	[admin_region_1] varchar(max) NULL, 
	[iso_subdivision] varchar(max) NULL, 
	[admin_region_2] varchar(max) NULL, 
	[load_time] datetime2(6) NULL
);