SELECT
    commande_id,
    quantite,
    ca_net
FROM {{ ref('fct_commandes_livraisons') }}
WHERE quantite <= 0
   OR ca_net < 0