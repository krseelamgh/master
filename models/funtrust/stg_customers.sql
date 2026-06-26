{{ config(materialized='view') }}
select 
    customer_id,
    first_name || ' ' || last_name   as full_name,
    email ,
    phone,
    date_of_birth ,
    {{ calculate_age('date_of_birth') }} AS current_age,
    gender,
    city,
    state,
    pincode,
    customer_segment,
    onboarded_date,
    is_active,
    updated_at
from {{ source('customers', 'customers') }}
where customer_id is not null