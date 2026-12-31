select sale_id, cd_product,quantity_sold,sale_price
from {{ ref('stg_detailsale_deduplicated') }}
where rn = 1
  and sale_id is not null
  and cd_product is not null
  and quantity_sold is not null
  and sale_price is not null