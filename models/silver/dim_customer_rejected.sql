select
    sc.customer_id,
    sc.last_name,
    sc.first_name,
    sc.postal_code,
    sc.cd_type_customer,
    convert_timezone('America/Toronto', current_timestamp()) as rejected_at,
    case
        when pc.cd_postal is null        then 'missing postal code'
        when tc.cd_type_customer is null then 'missing type customer'
    end as rejected_reason
from {{ ref('snap_customer') }} sc
left outer join {{ ref('dim_postal_code') }} pc
    on sc.postal_code = pc.cd_postal
left outer join {{ ref('dim_type_customer') }} tc
    on sc.cd_type_customer = tc.cd_type_customer
where pc.cd_postal is null
   or tc.cd_type_customer is null