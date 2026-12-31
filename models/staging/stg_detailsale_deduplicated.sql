with clean_detailsale as (
    select
        nullif(trim(sale_id), '') as sale_id,
        nullif(trim(cd_product), '') as cd_product,
        nullif(trim(quantity_sold), '') :: integer as quantity_sold,
        nullif(replace(trim(sale_price),',','.'), '') :: number(16,4) as sale_price
    from {{ source('bronze', 'detail_sale') }}
)
select
    *,
    row_number() over (partition by sale_id, cd_product  order by sale_id,cd_product) as rn
from clean_detailsale