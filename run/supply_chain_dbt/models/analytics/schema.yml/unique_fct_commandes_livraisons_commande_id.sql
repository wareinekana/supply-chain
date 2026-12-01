
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    commande_id as unique_field,
    count(*) as n_records

from SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
where commande_id is not null
group by commande_id
having count(*) > 1



  
  
      
    ) dbt_internal_test