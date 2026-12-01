
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT
    commande_id,
    quantite,
    ca_net
FROM SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
WHERE quantite <= 0
   OR ca_net < 0
  
  
      
    ) dbt_internal_test