-- ============================================================
-- Análise SQL: Agricultura Conservacionista em Mato Grosso
-- Censo Agropecuário 2017 (IBGE)
--
-- Autora: Aline Caroline Salgado de Barros Silva
-- TCC — Agronomia FAAZ/UFMT (2023)
--
-- Como executar (SQLite):
--   sqlite3 banco_dados.db < analise.sql
-- ============================================================


-- ============================================================
-- SEÇÃO 1: VISÃO GERAL DO ESTADO
-- ============================================================

-- 1.1 Resumo geral — práticas produtivas (média estadual)
SELECT
    'Plantio em Nível'                  AS pratica,
    ROUND(AVG(pct_plantio_nivel), 2)    AS media_pct,
    ROUND(MIN(pct_plantio_nivel), 2)    AS minimo_pct,
    ROUND(MAX(pct_plantio_nivel), 2)    AS maximo_pct
FROM praticas_produtivas
UNION ALL
SELECT
    'Rotação de Culturas',
    ROUND(AVG(pct_rotacao), 2),
    ROUND(MIN(pct_rotacao), 2),
    ROUND(MAX(pct_rotacao), 2)
FROM praticas_produtivas
UNION ALL
SELECT
    'Recuperação de Mata Ciliar',
    ROUND(AVG(pct_mata_ciliar), 2),
    ROUND(MIN(pct_mata_ciliar), 2),
    ROUND(MAX(pct_mata_ciliar), 2)
FROM praticas_produtivas
UNION ALL
SELECT
    'Reflorestamento de Nascentes',
    ROUND(AVG(pct_refloresta), 2),
    ROUND(MIN(pct_refloresta), 2),
    ROUND(MAX(pct_refloresta), 2)
FROM praticas_produtivas
UNION ALL
SELECT
    'Plantio Direto na Palha',
    ROUND(AVG(pct_plantio_direto), 2),
    ROUND(MIN(pct_plantio_direto), 2),
    ROUND(MAX(pct_plantio_direto), 2)
FROM praticas_produtivas;


-- 1.2 Resumo geral — fontes de água (média estadual)
SELECT
    'Nascentes'                     AS fonte,
    ROUND(AVG(pct_nascentes), 2)    AS media_pct,
    ROUND(MIN(pct_nascentes), 2)    AS minimo_pct,
    ROUND(MAX(pct_nascentes), 2)    AS maximo_pct
FROM fontes_agua
UNION ALL
SELECT
    'Rios e Riachos',
    ROUND(AVG(pct_rios), 2),
    ROUND(MIN(pct_rios), 2),
    ROUND(MAX(pct_rios), 2)
FROM fontes_agua
UNION ALL
SELECT
    'Poços e Cisternas Convencionais',
    ROUND(AVG(pct_pocos), 2),
    ROUND(MIN(pct_pocos), 2),
    ROUND(MAX(pct_pocos), 2)
FROM fontes_agua;


-- ============================================================
-- SEÇÃO 2: RANKINGS — PRÁTICAS PRODUTIVAS
-- (Top 10 melhores e 10 piores por prática)
-- ============================================================

-- 2.1 Rotação de Culturas — Top 10 melhores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_rotacao DESC) AS posicao,
    municipio,
    total_estab,
    rotacao_culturas                               AS estab_com_rotacao,
    ROUND(pct_rotacao, 2)                         AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_rotacao DESC
LIMIT 10;

-- 2.2 Rotação de Culturas — 10 piores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_rotacao ASC) + 131 AS posicao,
    municipio,
    total_estab,
    rotacao_culturas                                    AS estab_com_rotacao,
    ROUND(pct_rotacao, 2)                              AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_rotacao ASC
LIMIT 10;


-- 2.3 Plantio Direto na Palha — Top 10 melhores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_plantio_direto DESC) AS posicao,
    municipio,
    total_estab,
    plantio_direto                                        AS estab_com_plantio_direto,
    ROUND(pct_plantio_direto, 2)                         AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_plantio_direto DESC
LIMIT 10;

-- 2.4 Plantio Direto na Palha — 10 piores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_plantio_direto ASC) + 131 AS posicao,
    municipio,
    total_estab,
    plantio_direto                                             AS estab_com_plantio_direto,
    ROUND(pct_plantio_direto, 2)                              AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_plantio_direto ASC
LIMIT 10;


-- 2.5 Plantio em Nível — Top 10 melhores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_plantio_nivel DESC) AS posicao,
    municipio,
    total_estab,
    plantio_nivel                                        AS estab_com_plantio_nivel,
    ROUND(pct_plantio_nivel, 2)                         AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_plantio_nivel DESC
LIMIT 10;

-- 2.6 Plantio em Nível — 10 piores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_plantio_nivel ASC) + 131 AS posicao,
    municipio,
    total_estab,
    plantio_nivel                                             AS estab_com_plantio_nivel,
    ROUND(pct_plantio_nivel, 2)                              AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_plantio_nivel ASC
LIMIT 10;


-- 2.7 Recuperação de Mata Ciliar — Top 10 melhores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_mata_ciliar DESC) AS posicao,
    municipio,
    total_estab,
    mata_ciliar                                        AS estab_com_mata_ciliar,
    ROUND(pct_mata_ciliar, 2)                         AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_mata_ciliar DESC
LIMIT 10;

-- 2.8 Recuperação de Mata Ciliar — 10 piores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_mata_ciliar ASC) + 131 AS posicao,
    municipio,
    total_estab,
    mata_ciliar                                            AS estab_com_mata_ciliar,
    ROUND(pct_mata_ciliar, 2)                             AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_mata_ciliar ASC
LIMIT 10;


-- 2.9 Reflorestamento para Proteção de Nascentes — Top 10 melhores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_refloresta DESC) AS posicao,
    municipio,
    total_estab,
    refloresta_nascentes                              AS estab_com_refloresta,
    ROUND(pct_refloresta, 2)                         AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_refloresta DESC
LIMIT 10;

-- 2.10 Reflorestamento para Proteção de Nascentes — 10 piores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_refloresta ASC) + 131 AS posicao,
    municipio,
    total_estab,
    refloresta_nascentes                                   AS estab_com_refloresta,
    ROUND(pct_refloresta, 2)                              AS pct_propriedades
FROM praticas_produtivas
ORDER BY pct_refloresta ASC
LIMIT 10;


-- ============================================================
-- SEÇÃO 3: RANKINGS — FONTES DE ÁGUA
-- (Top 10 melhores e 10 piores por fonte)
-- ============================================================

-- 3.1 Nascentes — Top 10
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_nascentes DESC) AS posicao,
    municipio,
    total_estab,
    nascentes                                        AS estab_com_nascentes,
    ROUND(pct_nascentes, 2)                         AS pct_propriedades
FROM fontes_agua
ORDER BY pct_nascentes DESC
LIMIT 10;

-- 3.2 Nascentes — 10 piores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_nascentes ASC) + 131 AS posicao,
    municipio,
    total_estab,
    nascentes                                             AS estab_com_nascentes,
    ROUND(pct_nascentes, 2)                              AS pct_propriedades
FROM fontes_agua
ORDER BY pct_nascentes ASC
LIMIT 10;


-- 3.3 Rios e Riachos — Top 10
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_rios DESC) AS posicao,
    municipio,
    total_estab,
    rios_riachos                                AS estab_com_rios,
    ROUND(pct_rios, 2)                         AS pct_propriedades
FROM fontes_agua
ORDER BY pct_rios DESC
LIMIT 10;

-- 3.4 Rios e Riachos — 10 piores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_rios ASC) + 131 AS posicao,
    municipio,
    total_estab,
    rios_riachos                                     AS estab_com_rios,
    ROUND(pct_rios, 2)                              AS pct_propriedades
FROM fontes_agua
ORDER BY pct_rios ASC
LIMIT 10;


-- 3.5 Poços e Cisternas — Top 10
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_pocos DESC) AS posicao,
    municipio,
    total_estab,
    pocos_cisternas                              AS estab_com_pocos,
    ROUND(pct_pocos, 2)                         AS pct_propriedades
FROM fontes_agua
ORDER BY pct_pocos DESC
LIMIT 10;

-- 3.6 Poços e Cisternas — 10 piores
SELECT
    ROW_NUMBER() OVER (ORDER BY pct_pocos ASC) + 131 AS posicao,
    municipio,
    total_estab,
    pocos_cisternas                                   AS estab_com_pocos,
    ROUND(pct_pocos, 2)                              AS pct_propriedades
FROM fontes_agua
ORDER BY pct_pocos ASC
LIMIT 10;


-- ============================================================
-- SEÇÃO 4: ANÁLISES CRUZADAS
-- ============================================================

-- 4.1 Municípios acima da média estadual em TODAS as práticas
SELECT
    municipio,
    ROUND(pct_rotacao, 2)        AS pct_rotacao,
    ROUND(pct_plantio_direto, 2) AS pct_plantio_direto,
    ROUND(pct_plantio_nivel, 2)  AS pct_plantio_nivel,
    ROUND(pct_mata_ciliar, 2)    AS pct_mata_ciliar,
    ROUND(pct_refloresta, 2)     AS pct_refloresta
FROM praticas_produtivas
WHERE
    pct_rotacao        > (SELECT AVG(pct_rotacao)        FROM praticas_produtivas)
    AND pct_plantio_direto > (SELECT AVG(pct_plantio_direto) FROM praticas_produtivas)
    AND pct_plantio_nivel  > (SELECT AVG(pct_plantio_nivel)  FROM praticas_produtivas)
    AND pct_mata_ciliar    > (SELECT AVG(pct_mata_ciliar)    FROM praticas_produtivas)
    AND pct_refloresta     > (SELECT AVG(pct_refloresta)     FROM praticas_produtivas)
ORDER BY pct_rotacao DESC;


-- 4.2 Cruzamento práticas produtivas x fontes de água por município
SELECT
    p.municipio,
    ROUND(p.pct_rotacao, 2)        AS pct_rotacao,
    ROUND(p.pct_plantio_direto, 2) AS pct_plantio_direto,
    ROUND(f.pct_nascentes, 2)      AS pct_nascentes,
    ROUND(f.pct_rios, 2)           AS pct_rios
FROM praticas_produtivas p
JOIN fontes_agua f ON p.municipio = f.municipio
ORDER BY p.pct_rotacao DESC
LIMIT 20;


-- 4.3 Municípios com baixa adoção de práticas E baixo uso de nascentes
--     (possível perfil de menor conservação ambiental)
SELECT
    p.municipio,
    p.total_estab,
    ROUND(p.pct_rotacao, 2)    AS pct_rotacao,
    ROUND(p.pct_mata_ciliar, 2) AS pct_mata_ciliar,
    ROUND(f.pct_nascentes, 2)   AS pct_nascentes
FROM praticas_produtivas p
JOIN fontes_agua f ON p.municipio = f.municipio
WHERE
    p.pct_rotacao    < (SELECT AVG(pct_rotacao)    FROM praticas_produtivas)
    AND p.pct_mata_ciliar < (SELECT AVG(pct_mata_ciliar) FROM praticas_produtivas)
    AND f.pct_nascentes  < (SELECT AVG(pct_nascentes)   FROM fontes_agua)
ORDER BY p.pct_rotacao ASC
LIMIT 15;
