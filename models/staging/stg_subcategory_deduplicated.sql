with clean_subcategory as (
    select
        nullif(trim(cd_subcategory,'"'), '') as cd_subcategory,
        nullif(regexp_replace(initcap(trim(lib_subcategory,'"')), ' +', ' '), '') as lib_subcategory,
        nullif(regexp_replace(initcap(trim(cd_category,'""')), ' +', ' '), '') as cd_category
   from {{source('bronze','sub_category')}}
)
select
    *,
    row_number() over (partition by cd_subcategory order by lib_subcategory) as rn
from clean_subcategory