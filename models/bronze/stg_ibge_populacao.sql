{{ config(
    materialized='view',
    database='workspace'
) }}

select * from workspace.ibge.bronze_populacao