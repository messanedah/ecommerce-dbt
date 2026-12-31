with clean_customer as (
    select
        nullif(trim(customer_id), '') as customer_id,
        nullif(regexp_replace(initcap(trim(last_name)), ' +', ' '), '') as last_name,
        nullif(regexp_replace(initcap(trim(first_name)), ' +', ' '), '') as first_name,
        nullif(regexp_replace(initcap(trim(address)), ' +', ' '), '') as address,
        nullif(regexp_replace(trim(postal_code), ' +', ' '), '') as postal_code,
        nullif(regexp_replace(trim(city), ' +', ' '), '') as city,
        nullif(regexp_replace(trim(country), ' +', ' '), '') as country,
        nullif(regexp_replace(trim(cd_type_customer), ' +', ' '), '') as cd_type_customer
    from {{source('bronze','customer')}}
)
select
    *,
    row_number() over (partition by customer_id order by first_name, last_name) as rn
from clean_customer