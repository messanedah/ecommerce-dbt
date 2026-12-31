with source_ventes as (
    select count(*) as nb
    from {{ ref('stg_sale') }} s
    inner join {{ ref('stg_detail_sale') }} d on s.sale_id = d.sale_id
),
resultat as (
    select
        (select count(*) from {{ ref('fact_sale') }})
      + (select count(*) from {{ ref('fact_sale_rejected') }}) as nb
)
select s.nb as nb_source, r.nb as nb_resultat
from source_ventes s
cross join resultat r
where s.nb <> r.nb