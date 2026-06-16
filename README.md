# 🌱 Agricultura Conservacionista no Estado de Mato Grosso

Trabalho de Conclusão de Curso apresentado ao Departamento de Zootecnia e Extensão Rural da **Faculdade de Agronomia e Zootecnia (FAAZ/UFMT)** como requisito para obtenção do título de Bacharel em Agronomia.

**Orientador:** Prof. Dr. Diego Pierotti Procópio  
**Ano:** 2023

---

## 📌 Objetivo

Analisar as taxas de adoção de práticas de agricultura conservacionista e as principais fontes de água nas propriedades rurais dos municípios mato-grossenses, com base nos dados do **Censo Agropecuário de 2017** (IBGE).

---

## 📁 Estrutura do Repositório

```
📦 agricultura-conservacionista-mt/
│
├── 📂 dados/
│   └── dados_censo_agropecuario_2017.xlsx   → Dados extraídos do Censo Agropecuário 2017
│                                               (141 municípios de MT)
│                                               Abas: Práticas produtivas | Fonte de água
│
├── 📂 outputs/
│   ├── 01_taxa_adocao_por_pratica.png       → Taxa média de adoção por prática (estado)
│   ├── 02_top10_plantio_direto.png          → Top 10 municípios — plantio direto na palha
│   ├── 03_top10_rotacao_culturas.png        → Top 10 municípios — rotação de culturas
│   ├── 04_fontes_agua_mt.png                → Fontes de água nas propriedades rurais
│   └── 05_correlacao_praticas.png           → Correlação entre práticas conservacionistas
│
├── analise_agricultura_conservacionista.py  → Script Python de análise e geração de gráficos
├── TCC_ALINE_BARROS_versao_final.pdf      → Monografia completa (45 páginas)
└── README.md
```

---

## 🌿 Práticas Conservacionistas Analisadas

| Prática | Descrição |
|---|---|
| **Plantio em nível** | Cultivo em curvas de nível para reduzir erosão |
| **Rotação de culturas** | Alternância de espécies para manutenção da fertilidade |
| **Recuperação de mata ciliar** | Restauração da vegetação às margens de cursos d'água |
| **Reflorestamento para proteção de nascentes** | Recuperação do entorno de nascentes |
| **Plantio direto na palha** | Sistema que mantém a palhada para conservação do solo |

---

## 💧 Fontes de Água Analisadas

- Nascentes
- Rios e Riachos
- Poços e Cisternas Convencionais

---

## 🐍 Script de Análise Python

> **Nota:** o script Python e as queries SQL foram desenvolvidos após a conclusão do TCC, como extensão do trabalho para fins de portfólio e prática em análise de dados.

O arquivo `analise_agricultura_conservacionista.py` lê a planilha de dados e gera automaticamente os 5 gráficos na pasta `outputs/`.

**Como executar:**

```bash
pip install pandas matplotlib openpyxl numpy
python analise_agricultura_conservacionista.py
```

---

## 📊 Principais Resultados

- A **rotação de culturas** e o **plantio direto na palha** foram as práticas com maior taxa média de adoção nos municípios analisados (~12% cada).
- A **recuperação de mata ciliar** e o **reflorestamento de nascentes** apresentaram as menores taxas de adoção (~3%).
- **Rios e riachos** são a principal fonte de água nas propriedades rurais de MT (~70% dos estabelecimentos), seguidos de nascentes (~47%) e poços/cisternas (~34%).
- Há correlação positiva entre a adoção de plantio direto e rotação de culturas nos municípios.

---

## 📚 Dados

Os dados foram extraídos do **Censo Agropecuário 2017** (IBGE), abrangendo 141 municípios do Estado de Mato Grosso.

Fonte: [IBGE — Censo Agropecuário 2017](https://www.ibge.gov.br/estatisticas/economicas/agricultura-e-pecuaria/21814-2017-censo-agropecuario.html)

---

## 👩‍💻 Autora

**Aline Barros**  
Agrônoma | Data Analytics  
[LinkedIn](https://www.linkedin.com/in/alinecarolineb) • [GitHub](https://github.com/alinebarrosd)

## 📄 Licença

MIT License
