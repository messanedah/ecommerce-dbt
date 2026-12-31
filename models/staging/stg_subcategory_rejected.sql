{{ config(materialized='incremental', unique_key='rejected_id') }}

select
    {{ dbt_utils.generate_surrogate_key(['cd_subcategory', 'lib_subcategory', 'cd_category','rn']) }} as rejected_id,
    cd_subcategory,
    lib_subcategory,
    cd_category,
    case
        when cd_subcategory is null  then 'MISSING_SUBCATEGORY_CODE'
        when lib_subcategory is null then 'MISSING_SUBCATEGORY_DESCRIPTION'
        when cd_category is null then 'MISSING_CATEGORY_CODE'
        when rn > 1               then 'DUPLICATE_KEY'
    end as reject_reason,
    convert_timezone('America/Toronto', current_timestamp()) as rejected_at
from {{ ref('stg_subcategory_deduplicated') }}
where rn > 1 or cd_subcategory is null or lib_subcategory is null or cd_category is null