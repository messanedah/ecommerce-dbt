 {{ config(materialized='incremental', unique_key='rejected_id') }}

select
    {{ dbt_utils.generate_surrogate_key(['customer_id', 'last_name','first_name','address','postal_code','city','country','cd_type_customer', 'rn']) }} as rejected_id,
    customer_id,
    last_name,
    first_name,
    address,
    postal_code,
    city,
    country,
    cd_type_customer,
    case
        when customer_id is null  then 'MISSING CUSTOMER ID'
        when last_name is null then 'MISSING CUSTOMER LAST NAME'
        when postal_code is null then 'MISSING POSTAL CODE'
        when cd_type_customer is null then 'MISSING TYPE CUSTOMER CODE'
        when rn > 1               then 'DUPLICATE_KEY'
    end as reject_reason,
    convert_timezone('America/Toronto', current_timestamp()) as rejected_at
from {{ ref('stg_customer_deduplicated') }}
where rn > 1 or customer_id is null 
or last_name is null 
or postal_code is null 
or cd_type_customer is null