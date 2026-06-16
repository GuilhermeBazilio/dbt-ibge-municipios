# dbt-ibge-municipios

Pipeline de dados público com dbt Cloud + Databricks, usando dados de população municipal do IBGE (Censo 2022).

## Stack
- **Databricks Free** — armazenamento e processamento (Unity Catalog + Delta Lake)
- **dbt Cloud** — transformação e documentação dos dados

## Arquitetura
IBGE API → Bronze → Silver → Gold

| Camada | Modelo | Tipo | Descrição |
|--------|--------|------|-----------|
| Bronze | `stg_ibge_populacao` | View | Dados brutos sem transformação |
| Silver | `int_populacao_limpa` | View | Limpeza, cast de tipos e separação de UF |
| Gold | `mart_populacao_por_uf` | Table (Delta) | Agregação de população por estado |

## Como rodar

1. Configure a conexão Databricks no dbt Cloud (catalog: `workspace`)
2. Execute `dbt run` para materializar os modelos
3. Execute `dbt test` para validar qualidade dos dados
4. Execute `dbt docs generate` para gerar documentação

## Testes aplicados
- `not_null` e `unique` em `municipio_id`
- `not_null` em `populacao`
- `not_null` e `unique` em `uf`
