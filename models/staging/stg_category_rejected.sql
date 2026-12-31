{{ config(materialized='incremental', unique_key='rejected_id') }}

select
    {{ dbt_utils.generate_surrogate_key(['cd_category', 'lib_category', 'rn']) }} as rejected_id,
    cd_category,
    lib_category,
    case
        when cd_category is null  then 'MISSING_CATEGORY_CODE'
        when lib_category is null then 'MISSING_CATEGORY_DESCRIPTION'
        when rn > 1               then 'DUPLICATE_KEY'
    end as reject_reason,
    convert_timezone('America/Toronto', current_timestamp()) as rejected_at
from {{ ref('stg_category_deduplicated') }}
where rn > 1 or cd_category is null or lib_category is null