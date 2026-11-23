SELECT
    fournisseur_id,
    nom AS nom_fournisseur,
    pays,
    delai_contractuel_jours,
    score_fiabilite
FROM {{ source('raw_supply_chain', 'fournisseurs') }}