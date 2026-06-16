"""
Análise de Adoção de Agricultura Conservacionista e Fontes de Água
nos Municípios de Mato Grosso — Censo Agropecuário 2017

Autora: Aline Caroline Salgado de Barros Silva
TCC — Agronomia FAAZ/UFMT (2023)

Gera automaticamente 5 gráficos na pasta outputs/:
  01_taxa_adocao_por_pratica.png
  02_top10_plantio_direto.png
  03_top10_rotacao_culturas.png
  04_fontes_agua_mt.png
  05_correlacao_praticas.png
"""

import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.ticker as mticker
import numpy as np
from pathlib import Path

# ── Configurações gerais ──────────────────────────────────────────────────────
plt.rcParams.update({
    "figure.dpi": 150,
    "font.family": "DejaVu Sans",
    "axes.spines.top": False,
    "axes.spines.right": False,
})

DATA_PATH = Path("dados/dados_censo_agropecuario_2017.xlsx")
OUTPUT_DIR = Path("outputs")
OUTPUT_DIR.mkdir(exist_ok=True)

VERDE = "#2d6a4f"
AZUL  = "#1d3557"
CORES = ["#2d6a4f", "#52b788", "#95d5b2", "#1d3557", "#457b9d", "#a8dadc"]

# ── Leitura dos dados ─────────────────────────────────────────────────────────
print("📂 Lendo dados do Censo Agropecuário 2017...")

# Aba: Práticas produtivas
pp = pd.read_excel(DATA_PATH, sheet_name="Práticas produtivas", header=0)
pp.columns = [
    "localidade", "total_estab",
    "plantio_nivel", "rotacao_culturas", "mata_ciliar",
    "refloresta_nascentes", "plantio_direto",
    "pct_plantio_nivel", "pct_rotacao", "pct_mata_ciliar",
    "pct_refloresta", "pct_plantio_direto",
]
# Remove linhas sem localidade ou que sejam totais/médias
pp = pp[pp["localidade"].notna()]
pp = pp[~pp["localidade"].str.upper().str.contains("MATO GROSSO", na=False)]

# Calcula percentuais numericamente (ignora fórmulas do Excel)
for col_abs, col_pct in [
    ("plantio_nivel",       "pct_plantio_nivel"),
    ("rotacao_culturas",    "pct_rotacao"),
    ("mata_ciliar",         "pct_mata_ciliar"),
    ("refloresta_nascentes","pct_refloresta"),
    ("plantio_direto",      "pct_plantio_direto"),
]:
    pp[col_pct] = pp[col_abs] / pp["total_estab"]

# Limpa nome dos municípios
pp["municipio"] = pp["localidade"].str.replace(r"\s*\(MT\)", "", regex=True).str.strip()

# Aba: Fonte de água
fa = pd.read_excel(DATA_PATH, sheet_name="Fonte de água", header=0)
fa.columns = [
    "localidade", "total_estab",
    "nascentes", "rios_riachos", "pocos_cisternas",
    "pct_nascentes", "pct_rios", "pct_pocos",
]
fa = fa[fa["localidade"].notna()]
fa = fa[~fa["localidade"].str.upper().str.contains("MATO GROSSO", na=False)]

for col_abs, col_pct in [
    ("nascentes",      "pct_nascentes"),
    ("rios_riachos",   "pct_rios"),
    ("pocos_cisternas","pct_pocos"),
]:
    fa[col_pct] = fa[col_abs] / fa["total_estab"]

fa["municipio"] = fa["localidade"].str.replace(r"\s*\(MT\)", "", regex=True).str.strip()

print(f"   ✔ {len(pp)} municípios — práticas produtivas")
print(f"   ✔ {len(fa)} municípios — fontes de água\n")

# ── Gráfico 1: Taxa média de adoção por prática ───────────────────────────────
print("📊 Gerando gráfico 1: Taxa média de adoção por prática...")

praticas = {
    "Plantio em nível":          pp["pct_plantio_nivel"].mean(),
    "Rotação de culturas":       pp["pct_rotacao"].mean(),
    "Recuperação de\nmata ciliar": pp["pct_mata_ciliar"].mean(),
    "Reflorestamento de\nnascentes": pp["pct_refloresta"].mean(),
    "Plantio direto\nna palha":  pp["pct_plantio_direto"].mean(),
}

fig, ax = plt.subplots(figsize=(10, 5))
bars = ax.barh(list(praticas.keys()), [v * 100 for v in praticas.values()],
               color=CORES[:5], edgecolor="white", height=0.6)
ax.bar_label(bars, fmt="%.1f%%", padding=4, fontsize=10)
ax.set_xlabel("Taxa média de adoção (%)", fontsize=11)
ax.set_title("Taxa Média de Adoção de Práticas de Agricultura Conservacionista\nnos Municípios de Mato Grosso — Censo Agropecuário 2017",
             fontsize=12, fontweight="bold", pad=14)
ax.set_xlim(0, max(praticas.values()) * 140)
ax.xaxis.set_major_formatter(mticker.PercentFormatter())
plt.tight_layout()
fig.savefig(OUTPUT_DIR / "01_taxa_adocao_por_pratica.png")
plt.close()
print("   ✔ outputs/01_taxa_adocao_por_pratica.png")

# ── Gráfico 2: Top 10 — Plantio direto ───────────────────────────────────────
print("📊 Gerando gráfico 2: Top 10 municípios — Plantio direto na palha...")

top10_pd = pp.nlargest(10, "pct_plantio_direto")[["municipio", "pct_plantio_direto"]].iloc[::-1]

fig, ax = plt.subplots(figsize=(10, 5))
bars = ax.barh(top10_pd["municipio"], top10_pd["pct_plantio_direto"] * 100,
               color=VERDE, edgecolor="white", height=0.6)
ax.bar_label(bars, fmt="%.1f%%", padding=4, fontsize=10)
ax.set_xlabel("Estabelecimentos com plantio direto (%)", fontsize=11)
ax.set_title("Top 10 Municípios com Maior Adoção de\nPlantio Direto na Palha — MT, 2017",
             fontsize=12, fontweight="bold", pad=14)
ax.xaxis.set_major_formatter(mticker.PercentFormatter())
plt.tight_layout()
fig.savefig(OUTPUT_DIR / "02_top10_plantio_direto.png")
plt.close()
print("   ✔ outputs/02_top10_plantio_direto.png")

# ── Gráfico 3: Top 10 — Rotação de culturas ──────────────────────────────────
print("📊 Gerando gráfico 3: Top 10 municípios — Rotação de culturas...")

top10_rc = pp.nlargest(10, "pct_rotacao")[["municipio", "pct_rotacao"]].iloc[::-1]

fig, ax = plt.subplots(figsize=(10, 5))
bars = ax.barh(top10_rc["municipio"], top10_rc["pct_rotacao"] * 100,
               color=AZUL, edgecolor="white", height=0.6)
ax.bar_label(bars, fmt="%.1f%%", padding=4, fontsize=10)
ax.set_xlabel("Estabelecimentos com rotação de culturas (%)", fontsize=11)
ax.set_title("Top 10 Municípios com Maior Adoção de\nRotação de Culturas — MT, 2017",
             fontsize=12, fontweight="bold", pad=14)
ax.xaxis.set_major_formatter(mticker.PercentFormatter())
plt.tight_layout()
fig.savefig(OUTPUT_DIR / "03_top10_rotacao_culturas.png")
plt.close()
print("   ✔ outputs/03_top10_rotacao_culturas.png")

# ── Gráfico 4: Fontes de água — média estadual ────────────────────────────────
print("📊 Gerando gráfico 4: Fontes de água no estado...")

fontes = {
    "Nascentes":                  fa["pct_nascentes"].mean(),
    "Rios e Riachos":             fa["pct_rios"].mean(),
    "Poços e Cisternas\nConvencionais": fa["pct_pocos"].mean(),
}

fig, ax = plt.subplots(figsize=(7, 4))
bars = ax.bar(list(fontes.keys()), [v * 100 for v in fontes.values()],
              color=["#52b788", "#457b9d", "#a8dadc"], edgecolor="white", width=0.5)
ax.bar_label(bars, fmt="%.1f%%", padding=4, fontsize=11)
ax.set_ylabel("Taxa média de uso (%)", fontsize=11)
ax.set_title("Fontes de Água nas Propriedades Rurais de MT\nCenso Agropecuário 2017",
             fontsize=12, fontweight="bold", pad=14)
ax.set_ylim(0, max(fontes.values()) * 130)
ax.yaxis.set_major_formatter(mticker.PercentFormatter())
plt.tight_layout()
fig.savefig(OUTPUT_DIR / "04_fontes_agua_mt.png")
plt.close()
print("   ✔ outputs/04_fontes_agua_mt.png")

# ── Gráfico 5: Correlação entre práticas ─────────────────────────────────────
print("📊 Gerando gráfico 5: Correlação entre práticas conservacionistas...")

fig, ax = plt.subplots(figsize=(7, 6))
ax.scatter(pp["pct_plantio_direto"] * 100, pp["pct_rotacao"] * 100,
           alpha=0.6, color=VERDE, edgecolors="white", linewidths=0.5, s=60)

# Linha de tendência
z = np.polyfit(pp["pct_plantio_direto"].dropna(), pp["pct_rotacao"].dropna(), 1)
p = np.poly1d(z)
x_line = np.linspace(pp["pct_plantio_direto"].min(), pp["pct_plantio_direto"].max(), 100)
ax.plot(x_line * 100, p(x_line) * 100, color=AZUL, linewidth=1.5, linestyle="--", label="Tendência")

ax.set_xlabel("Plantio Direto na Palha (%)", fontsize=11)
ax.set_ylabel("Rotação de Culturas (%)", fontsize=11)
ax.set_title("Correlação entre Plantio Direto e\nRotação de Culturas — Municípios de MT, 2017",
             fontsize=12, fontweight="bold", pad=14)
ax.legend(fontsize=10)
ax.xaxis.set_major_formatter(mticker.PercentFormatter())
ax.yaxis.set_major_formatter(mticker.PercentFormatter())

corr = pp["pct_plantio_direto"].corr(pp["pct_rotacao"])
ax.annotate(f"r = {corr:.2f}", xy=(0.05, 0.92), xycoords="axes fraction",
            fontsize=11, color=AZUL)

plt.tight_layout()
fig.savefig(OUTPUT_DIR / "05_correlacao_praticas.png")
plt.close()
print("   ✔ outputs/05_correlacao_praticas.png")

# ── Resumo estatístico ────────────────────────────────────────────────────────
print("\n📋 Resumo estatístico — Práticas produtivas:")
resumo = pp[["pct_plantio_nivel","pct_rotacao","pct_mata_ciliar",
             "pct_refloresta","pct_plantio_direto"]].describe()
resumo.index.name = None
resumo.columns = ["Plantio nível","Rotação","Mata ciliar","Reflorest.","Plantio direto"]
print((resumo * 100).round(1).to_string())

print("\n📋 Resumo estatístico — Fontes de água:")
resumo_fa = fa[["pct_nascentes","pct_rios","pct_pocos"]].describe()
resumo_fa.columns = ["Nascentes","Rios/Riachos","Poços/Cisternas"]
print((resumo_fa * 100).round(1).to_string())

print("\n✅ Análise concluída! Gráficos salvos em outputs/")
