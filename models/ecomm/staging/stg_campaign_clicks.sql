{{ config(materialized='view') }}

select CLICK_ID,
	CAMPAIGN_ID,
	CUSTOMER_ID,
	CLICKED_AT,
	DEVICE_TYPE,
	CONVERTED
from {{ source('marketing', 'campaign_clicks') }}