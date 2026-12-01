SELECT
    commande_id,
    quantite,
    ca_net
FROM SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
WHERE quantite <= 0
   OR ca_net < 0