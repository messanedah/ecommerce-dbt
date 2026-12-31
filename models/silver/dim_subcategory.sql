 select row_number() over (order by s.cd_subcategory) as id_dim_subcategory,
 s.cd_subcategory, s.lib_subcategory, d.id_dim_category
 from
 {{ref('stg_subcategory')}} s
 left outer join  {{ref('dim_category')}} d on s.cd_category=d.cd_category
 where d.id_dim_category is not null