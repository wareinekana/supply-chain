{% docs __overview__ %}
# Documentation Data Platform — Supply Chain

Ce projet transforme les données brutes de l'ERP (**PostgreSQL**) et des capteurs logistiques (**MinIO**) vers **Snowflake** (`SUPPLY_CHAIN_DB.ANALYTICS`), orchestré par **Kestra**.

### Architecture des couches
* **RAW :** Ingestion incrémentale (commandes, logs IoT Parquet) et full-load des référentiels.
* **ANALYTICS :** Modèle en étoile (`fct_commandes_livraisons`, `dim_produits`, `dim_entrepots`).
* **Qualité & Gouvernance :** Contrôle de fraîcheur (`dbt source freshness`), tests d'intégrité, tests métier SQL (`tests/`) et politique RBAC / masquage Snowflake.
{% enddocs %}