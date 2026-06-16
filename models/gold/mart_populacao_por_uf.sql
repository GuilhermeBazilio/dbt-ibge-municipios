{{ config(
    materialized='table',
    database='workspace',
    file_format='delta'
) }}

with silver as (
    select * from {{ ref('int_populacao_limpa') }}
)
select
    uf,
    count(*)         as qtd_municipios,
    sum(populacao)   as populacao_total,
    avg(populacao)   as populacao_media
from silver
group by uf
order by populacao_total desc