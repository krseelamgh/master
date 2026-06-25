{{ config(materialized='view') }}

select CAMPAIGN_ID,
	CAMPAIGN_NAME,
	CHANNEL,
	START_DATE,
	END_DATE,
	BUDGET,
	SPEND,
	TARGET_SEGMENT
from {{ source('marketing', 'campaigns') }}