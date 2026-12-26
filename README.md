## A suffering manual-session of implementing airflow pipeline with dbt_v2 (3-30x faster than dbt_v1)

### Current stack will include astronomer-cli for deving airflow, cosmos which supports dbt_v2 to integrate each dbt model and test into separate airflow task, airflow 3.2.x-3.4.x for orchestrating, python 3.13, databricks will provide compute and unity catalog managed delta tables, dbt_v2 for transformations. Probably lakeflow jobs as a callback with pyspark, adls gen2 as a source and staging area.

requirements for docker, pyproject.toml for local uv, probably change later for uv in docker as well with simple copy of local dependecies

roadmap within the same repo:
1) for dbt_v2 version:
find multiple APIs for data source with real-time data, implement staging within ADLS using notebooks (passing new paths or cloudfiles for incremental reading if I built tables already) to move the data to downstream and start transforming it with dbt.
1. databricks notebooks/azure function apps to bring data to the staging area 
2. dbt v2 for transformations and quarantine table handling

2) rebuild fully with declerative pipelines
3) rebuild fully with pyspark orchestrated via lakeflow job (bad approuch if databricks is used)

---
patch elt repo's shitty architecture and use notebooks for staging and migrate to databricks, make merge upserts better.

side-quest (redpandas as a data source/another example will use CEX real-time api)
separate repo for streaming data with pyspark structured streaming and declerative pipelines