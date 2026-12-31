select
    row_number() over (order by zg.code_commune_postal) as id_dim_postal_code,
    zg.code_commune_postal as cd_postal,
    zg.postal_commune_name,
    d.id_dim_department
from {{ ref('stg_file_zone_geographique') }} zg
inner join {{ ref('dim_department') }} d
    on zg.code_department = d.cd_department