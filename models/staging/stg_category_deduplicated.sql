with clean_category as (
    select
        nullif(trim(cd_category), '') as cd_category,
        nullif(regexp_replace(initcap(trim(lib_category)), ' +', ' '), '') as lib_category
    from {{ source('bronze', 'category') }}
)
select
    *,
    row_number() over (partition by cd_category order by lib_category) as rn
from clean_category