CREATE TABLE [dbo].[bing_covid19_data_2022] (

	[id] int NULL, 
	[updated] date NULL, 
	[confirmed] int NULL, 
	[confirmed_change] int NULL, 
	[deaths] int NULL, 
	[deaths_change] smallint NULL, 
	[recovered] int NULL, 
	[recovered_change] int NULL, 
	[latitude] float NULL, 
	[longitude] float NULL, 
	[iso2] varchar(max) NULL, 
	[iso3] varchar(max) NULL, 
	[country_region] varchar(max) NULL, 
	[admin_region_1] varchar(max) NULL, 
	[iso_subdivision] varchar(max) NULL, 
	[admin_region_2] varchar(max) NULL, 
	[load_time] datetime2(6) NULL
);