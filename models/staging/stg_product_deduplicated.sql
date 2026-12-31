with clean_product as (
    select
        nullif(trim(cd_product), '') as cd_product,
        nullif(regexp_replace(initcap(trim(lib_product)), ' +', ' '), '') as lib_product,
        nullif(replace(trim(price_product),',','.'), '') ::number(16,4) as price_product,
        nullif(trim(cd_subcategory), '') as cd_subcategory
    from {{ source('bronze', 'product') }}
)
select
    *,
    row_number() over (partition by cd_product order by lib_product) as rn
from clean_product