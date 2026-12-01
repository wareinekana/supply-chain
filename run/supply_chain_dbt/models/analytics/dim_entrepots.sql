
  
    

create or replace transient table SUPPLY_CHAIN_DB.ANALYTICS.dim_entrepots
    
    
    
    
    

    as (SELECT
    entrepot_id,
    ville,
    region,
    capacite_palettes,
    latitude,
    longitude
FROM SUPPLY_CHAIN_DB.RAW.entrepots
    )
;


  