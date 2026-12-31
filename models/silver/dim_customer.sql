select
    row_number() over (order by sc.customer_id, sc.dbt_valid_from) as id_dim_customer,
    sc.dbt_valid_from as valid_from,
    sc.dbt_valid_to   as valid_to,
    case when sc.dbt_valid_to is null then 1 else 0 end as is_current_version,
    sc.customer_id,
    sc.last_name,
    sc.first_name,
    sc.address,
    pc.id_dim_postal_code,
    tc.id_dim_type_customer
from {{ ref('snap_customer') }} sc
left outer join {{ ref('dim_postal_code') }} pc
    on sc.postal_code = pc.cd_postal
left outer join {{ ref('dim_type_customer') }} tc
    on sc.cd_type_customer = tc.cd_type_customer
where pc.cd_postal is not null
  and tc.cd_type_customer is not null