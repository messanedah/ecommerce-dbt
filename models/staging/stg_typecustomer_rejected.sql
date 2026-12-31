 {{ config(materialized='incremental', unique_key='rejected_id') }}

select
    {{ dbt_utils.generate_surrogate_key(['cd_type_customer', 'lib_type_customer', 'rn']) }} as rejected_id,
    cd_type_customer,
    lib_type_customer,
    case
        when cd_type_customer is null  then 'MISSING_TYPE_CUSTOMER_CODE'
        when lib_type_customer is null then 'MISSING_TYPE_CUSTOMER_DESCRIPTION'
        when rn > 1               then 'DUPLICATE_KEY'
    end as reject_reason,
    convert_timezone('America/Toronto', current_timestamp()) as rejected_at
from {{ ref('stg_typecustomer_deduplicated') }}
where rn > 1 or cd_type_customer is null or lib_type_customer is null