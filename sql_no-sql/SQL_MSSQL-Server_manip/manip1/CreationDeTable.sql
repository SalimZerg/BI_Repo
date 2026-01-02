USE [test]
GO

/****** Object:  Table [dbo].[incom2024_delay_example_dataset]    Script Date: 3/16/2025 6:18:05 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[incom2024_delay_example_dataset](
	[payment_type] [nvarchar](50) NOT NULL,
	[profit_per_order] [float] NOT NULL,
	[sales_per_customer] [float] NOT NULL,
	[category_id] [float] NOT NULL,
	[category_name] [nvarchar](50) NOT NULL,
	[customer_city] [nvarchar](50) NOT NULL,
	[customer_country] [nvarchar](50) NOT NULL,
	[customer_id] [float] NOT NULL,
	[customer_segment] [nvarchar](50) NOT NULL,
	[customer_state] [nvarchar](50) NOT NULL,
	[customer_zipcode] [float] NOT NULL,
	[department_id] [float] NOT NULL,
	[department_name] [nvarchar](50) NOT NULL,
	[latitude] [float] NULL,
	[longitude] [float] NULL,
	[market] [nvarchar](50) NOT NULL,
	[order_city] [nvarchar](50) NOT NULL,
	[order_country] [nvarchar](50) NOT NULL,
	[order_customer_id] [float] NOT NULL,
	[order_date] [nvarchar](50) NOT NULL,
	[order_id] [float] NOT NULL,
	[order_item_cardprod_id] [float] NOT NULL,
	[order_item_discount] [float] NOT NULL,
	[order_item_discount_rate] [float] NOT NULL,
	[order_item_id] [float] NOT NULL,
	[order_item_product_price] [float] NOT NULL,
	[order_item_profit_ratio] [float] NOT NULL,
	[order_item_quantity] [float] NOT NULL,
	[sales] [float] NOT NULL,
	[order_item_total_amount] [float] NOT NULL,
	[order_profit_per_order] [float] NOT NULL,
	[order_region] [nvarchar](50) NOT NULL,
	[order_state] [nvarchar](50) NOT NULL,
	[order_status] [nvarchar](50) NOT NULL,
	[product_card_id] [float] NOT NULL,
	[product_category_id] [float] NOT NULL,
	[product_name] [nvarchar](50) NOT NULL,
	[product_price] [float] NOT NULL,
	[shipping_date] [nvarchar](50) NOT NULL,
	[shipping_mode] [nvarchar](50) NOT NULL,
	[label] [smallint] NOT NULL
) ON [PRIMARY]
GO

