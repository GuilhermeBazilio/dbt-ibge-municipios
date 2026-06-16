{{ config(
    materialized='view',
    database='workspace'
) }}

with fonte as (
    select * from {{ ref('stg_ibge_populacao') }}
)
select
    cast(municipio_id as string)    as municipio_id,
    split(municipio_nome, ' - ')[0] as municipio_nome,
    split(municipio_nome, ' - ')[1] as uf,
    cast(populacao as bigint)       as populacao
from fonte
where populacao is not null