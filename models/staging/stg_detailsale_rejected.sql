{{ config(materialized='incremental', unique_key='rejected_id') }}

select
    {{ dbt_utils.generate_surrogate_key(['sale_id', 'cd_product', 'quantity_sold', 'sale_price', 'rn']) }} as rejected_id,
    sale_id,
    cd_product,
    quantity_sold,
    sale_price,
    case
        when sale_id is null  then 'MISSING SALE ID'
        when cd_product is null then 'MISSING PRODUCT KEY'
        when quantity_sold is null then 'MISSING QUANTITY SOLD'
        when sale_price is null then 'MISSING SALE PRICE '
        when rn > 1               then 'DUPLICATE_KEY'
    end as reject_reason,
    convert_timezone('America/Toronto', current_timestamp()) as rejected_at
from {{ ref('stg_detailsale_deduplicated') }}
where rn > 1 or sale_id is null or cd_product is null or quantity_sold is null or sale_price is null
