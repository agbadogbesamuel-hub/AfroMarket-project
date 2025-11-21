import pandas as pd
import sqlite3
import matplotlib.pyplot as plt
import seaborn as sns

# ==============================
# CONFIGURATION
# ==============================
sns.set_style("whitegrid")
plt.rcParams['figure.figsize'] = (14, 6)
plt.rcParams['font.size'] = 10

DB_PATH = "db/Projet_afro_market"

# ==============================
# CONNEXION À LA BASE
# ==============================
conn = sqlite3.connect(DB_PATH)

# ==========================================================
# GRAPH 1 — CA MENSUEL
# ==========================================================
print(" CA Mensuel...")

df_revenue = pd.read_sql_query("SELECT * FROM v_revenue_monthly", conn)

fig, ax = plt.subplots(figsize=(14, 6))
ax.plot(df_revenue['year_month'], df_revenue['revenue_eur'], 
        marker='o', linewidth=2, color='#2E86AB')
ax.fill_between(range(len(df_revenue)), df_revenue['revenue_eur'], 
                alpha=0.3, color='#2E86AB')

ax.set_title("Évolution du Chiffre d'Affaires Mensuel (EUR)", fontsize=14, fontweight='bold')
ax.set_xlabel("Mois")
ax.set_ylabel("Revenu (EUR)")
plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("01_revenue_monthly.png", dpi=300)
print("   ✓ Saved : 01_revenue_monthly.png")
plt.close()


# ==========================================================
# GRAPH 2 — TOP 10 PRODUITS
# ==========================================================
print("🥇 Top 10 Produits...")

df_products = pd.read_sql_query(
    "SELECT * FROM v_top_products LIMIT 10",
    conn
)

fig, ax = plt.subplots(figsize=(14, 8))
bars = ax.barh(df_products['name'], df_products['revenue_eur'], color='#A23B72')
ax.invert_yaxis()

ax.set_title("Top 10 Produits par Revenu (EUR)", fontsize=14, fontweight='bold')
ax.set_xlabel("Revenu (EUR)")

for bar in bars:
    width = bar.get_width()
    ax.text(width, bar.get_y() + bar.get_height()/2,
            f"{width:,.0f}€", va='center', ha='left', fontsize=10, fontweight='bold')

plt.tight_layout()
plt.savefig("02_top_products.png", dpi=300)
print("   ✓ Saved : 02_top_products.png")
plt.close()


# ==========================================================
# GRAPH 3 — TOP 10 CLIENTS
# =========================================================
print("👑 Top 10 Clients...")

df_customers = pd.read_sql_query(
    "SELECT * FROM v_top_customers LIMIT 10",
    conn
)

fig, ax = plt.subplots(figsize=(14, 8))
bars = ax.barh(df_customers['name'], df_customers['lifetime_value'], color='#F18F01')
ax.invert_yaxis()

ax.set_title("Top 10 Clients par Valeur Totale (EUR)", fontsize=14, fontweight='bold')
ax.set_xlabel("Valeur Totale (EUR)")

for bar in bars:
    width = bar.get_width()
    ax.text(width, bar.get_y() + bar.get_height()/2,
            f"{width:,.0f}€", va='center', ha='left', fontsize=10, fontweight='bold')

plt.tight_layout()
plt.savefig("03_top_customers.png", dpi=300)
print("   ✓ Saved : 03_top_customers.png")
plt.close()


# ==========================================================
# GRAPH 4 — RETOURS PAR PRODUIT
# ==========================================================
print("↩️ Retours par Produit...")

df_returns = pd.read_sql_query(
    "SELECT * FROM v_returns_by_product LIMIT 10",
    conn
)

fig, ax = plt.subplots(figsize=(14, 8))
bars = ax.barh(df_returns['name'], df_returns['num_returns'], color='#C1121F')
ax.invert_yaxis()

ax.set_title("Top 10 Produits avec le Plus de Retours", fontsize=14, fontweight='bold')
ax.set_xlabel("Nombre de Retours")

for bar in bars:
    width = int(bar.get_width())
    ax.text(width, bar.get_y() + bar.get_height()/2,
            f"{width}", va='center', ha='left', fontsize=10, fontweight='bold')

plt.tight_layout()
plt.savefig("04_returns_by_product.png", dpi=300)
print("   ✓ Saved : 04_returns_by_product.png")
plt.close()


# ==============================
# FIN + CLEANUP
# ==============================
conn.close()

print("\n" + "="*70)
print(" 4 GRAPHES GÉNÉRÉS AVEC SUCCÈS !")

