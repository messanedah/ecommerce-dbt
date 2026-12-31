with clean_type_customer as (
    select
        nullif(trim(cd_type_customer), '') as cd_type_customer,
        nullif(regexp_replace(initcap(trim(lib_type_customer)), ' +', ' '), '') as lib_type_customer
    from {{ source('bronze', 'type_customer') }}
)
select
    *,
    row_number() over (partition by cd_type_customer order by lib_type_customer) as rn
from clean_type_customer