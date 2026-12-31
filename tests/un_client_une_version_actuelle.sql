select customer_id, count(*) as nb_versions_actuelles
from {{ ref('dim_customer') }}
where is_current_version = 1
group by customer_id
having count(*) > 1