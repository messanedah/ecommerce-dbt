{{ config(materialized='incremental', unique_key='rejected_id') }}

select
    {{ dbt_utils.generate_surrogate_key(['sale_id', 'dt_sale','customer_id', 'rn']) }} as rejected_id,
    sale_id,
    dt_sale,
    customer_id,
    case
        when sale_id is null  then 'MISSING SALE CODE'
        when dt_sale is null then 'MISSING DATE SALE'
        when customer_id is null then 'MISSING CUSTOMER ID'
        when rn > 1               then 'DUPLICATE_KEY SALE'
    end as reject_reason,
    convert_timezone('America/Toronto', current_timestamp()) as rejected_at
from {{ ref('stg_sale_deduplicated') }}
where rn > 1 or sale_id is null or dt_sale is null OR customer_id IS NULL