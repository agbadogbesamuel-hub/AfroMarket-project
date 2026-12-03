# 🛒 AfroMarket — Analyse des ventes e-commerce

Analyse de bout en bout des données opérationnelles d'**AfroMarket**, une place de marché e-commerce fictive opérant en Afrique de l'Ouest (Bénin, Togo, Ghana, Côte d'Ivoire…) : nettoyage de 11 fichiers sources, conversion multi-devises, modèle relationnel SQLite, vues SQL analytiques et visualisations Python.

**Stack :** Python (pandas, Matplotlib, seaborn) · SQL · SQLite · Jupyter

---

## ❓ Questions métier

1. Comment évolue le chiffre d'affaires mois par mois ?
2. Quels produits génèrent le plus de revenus ?
3. Qui sont les clients les plus rentables ?
4. Quels produits sont le plus souvent retournés, et à quel coût ?

## 📊 Périmètre des données

| Élément | Valeur |
|---|---|
| Fichiers sources | 11 CSV (commandes, lignes de commande, clients, produits, paiements, retours, expéditions, fournisseurs, employés, tickets support, taux de change) |
| Commandes | 1 500 (janvier 2024 → octobre 2025) |
| Clients | 300 |
| Chiffre d'affaires total | ≈ 3,15 M€ |

## 🔧 Démarche

1. **Nettoyage** (`scripts/cleaning.ipynb`) — normalisation des dates aux formats hétérogènes, harmonisation des textes (noms, e-mails, pays), suppression des doublons, correction des montants invalides, validation des clés primaires et étrangères.
2. **Transformation** (`scripts/transform.ipynb`) — conversion de tous les montants XOF / USD en EUR par jointure avec la table des taux de change, calcul des totaux par commande, livraison et produit, contrôle de validité des paiements.
3. **Modélisation** (`db/Script_CreateTable.sql`) — base SQLite relationnelle (voir `output/ER_diagram.png`).
4. **Vues analytiques** (`db/Views_AfroMarket.sql`) — `v_revenue_monthly`, `v_top_products`, `v_top_customers`, `v_returns_by_product`.
5. **Visualisation** (`scripts/analytics_graphs.py`) — génération automatique de 4 graphiques à partir des vues.

## 📈 Résultats

| Chiffre d'affaires mensuel | Top produits |
|---|---|
| ![CA mensuel](output/01_revenue_monthly.png) | ![Top produits](output/02_top_products.png) |

| Top clients | Retours par produit |
|---|---|
| ![Top clients](output/03_top_customers.png) | ![Retours](output/04_returns_by_product.png) |

## 📁 Structure

```
AfroMarket-project/
├── data_raw/          # 11 fichiers CSV bruts
├── data_clean/        # Étape 1 : données nettoyées
├── data_cleaned/      # Étape 2 : données transformées (montants en EUR, totaux)
├── db/                # Base SQLite, script de création, vues analytiques
├── scripts/           # Notebooks de nettoyage / transformation, script des graphiques
└── output/            # Graphiques et diagramme entité-relation
```

## ▶️ Exécution

```bash
pip install pandas matplotlib seaborn
python scripts/analytics_graphs.py
```

---

*Auteur : Josfrid Samuel AGBADOGBE — projet réalisé en 2025. Données synthétiques.*
