
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT
    log_id,
    commande_id,
    temperature_conteneur_c,
    humidite_pct
FROM SUPPLY_CHAIN_DB.RAW.logs_transport_iot
WHERE humidite_pct < 0
   OR humidite_pct > 100
   OR temperature_conteneur_c < -40
   OR temperature_conteneur_c > 60
  
  
      
    ) dbt_internal_test