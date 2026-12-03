
  
    

create or replace transient table SUPPLY_CHAIN_DB.ANALYTICS.dim_fournisseurs
    

    
    
    
    
    as (SELECT
    fournisseur_id,
    nom AS nom_fournisseur,
    pays,
    delai_contractuel_jours,
    score_fiabilite
FROM SUPPLY_CHAIN_DB.RAW.fournisseurs
    )
;


  