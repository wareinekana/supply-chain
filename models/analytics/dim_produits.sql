SELECT
    produit_id,
    nom_produit,
    categorie,
    fournisseur_id,
    prix_unitaire,
    cout_achat,
    (prix_unitaire - cout_achat) AS marge_unitaire_brute,
    poids_kg,
    seuil_alerte,
    stock_actuel,
    CASE WHEN stock_actuel <= seuil_alerte THEN TRUE ELSE FALSE END AS est_en_alerte_stock
FROM {{ source('raw_supply_chain', 'produits') }}