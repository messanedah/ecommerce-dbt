 {{ config(materialized='incremental', unique_key='rejected_id') }}

select
    {{ dbt_utils.generate_surrogate_key(['cd_product', 'lib_product','price_product','cd_subcategory', 'rn']) }} as rejected_id,
    cd_product,
    lib_product,
    price_product,
    cd_subcategory,
    case
        when cd_product is null  then 'MISSING_PRODUCT_CODE'
        when lib_product is null then 'MISSING_PRODUCT_DESCRIPTION'
        when price_product is null then 'MISSING_PRODUCT_PRICE'
        when cd_subcategory is null then 'MISSING_PRODUCT_SUBCATEGORY'
        when rn > 1               then 'DUPLICATE_KEY'
    end as reject_reason,
    convert_timezone('America/Toronto', current_timestamp()) as rejected_at
from {{ ref('stg_product_deduplicated') }}
where rn > 1 or cd_product is null or lib_product is null or price_product is null or cd_subcategory is null