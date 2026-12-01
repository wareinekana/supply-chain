
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT
    commande_id,
    date_commande,
    date_livraison_reelle
FROM SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
WHERE date_livraison_reelle IS NOT NULL
  AND date_livraison_reelle < date_commande
  
  
      
    ) dbt_internal_test