-- Крок 1 — Дедублікація
WITH deduplicated_data AS (
  SELECT *,
    ROW_NUMBER() OVER (
      PARTITION BY ad_id, date 
      ORDER BY timestamp DESC
    ) AS rn
  FROM `local-turbine-465616-f6.marketing.marketing_ads_raw`
),

-- Крок 2 — Денні метрики
daily_metrics AS (
  SELECT
    source,
    date,
    SUM(spend) AS daily_spend,
    SUM(impressions) AS daily_impressions,
    SUM(clicks) AS daily_clicks,
    SUM(installs) AS daily_installs,
    SUM(registrations) AS daily_reg
  FROM deduplicated_data
  WHERE rn = 1
  GROUP BY source, date
),

--Крок 3 — Метрики по каналу за весь період
total_channel_metrics AS (
  SELECT
    source,
    SUM(daily_spend) AS total_spend,
    SUM(daily_impressions) AS total_impressions,
    SUM(daily_clicks) AS total_clicks,
    SUM(daily_installs) AS total_installs,
    SUM(daily_reg) AS total_reg
  FROM daily_metrics
  GROUP BY source
),

-- Крок 3.1 — Розрахунок фінальних маркетингових та продуктових метрик
metrics_calculation AS (
  SELECT 
    source,
    total_spend,
+   (total_spend / NULLIF(total_impressions,0)) * 1000 AS cpm, 
    (total_clicks / NULLIF(total_impressions,0)) * 100 AS ctr_pct,
    (total_installs / NULLIF(total_clicks,0)) * 100 AS cr_click_install_pct,
    (total_reg / NULLIF(total_installs,0)) * 100 AS cr_install_reg_pct,
+   total_spend / NULLIF(total_reg,0) AS cac,

  -- Додаємо дані LTV в таблицю
    CASE 
      WHEN source = 'tiktok' THEN 8.50
      WHEN source = 'google' THEN 12.40
      WHEN source = 'meta' THEN 6.20
      ELSE 0 
    END AS ltv
   FROM total_channel_metrics
),

-- КРОК 4 — АНАЛІЗ 

--Крок 4.1 - Який канал має найнижчий CAC
the_lowest_cac_channel AS (
SELECT 
    source,
    ROUND(cac, 2) AS cac
FROM metrics_calculation 
WHERE cac > 0
ORDER BY cac ASC
LIMIT 1
),

-- КРОК 4.2 — Де найбільші втрати у воронці 
the_biggest_drop_offs_in_the_funnel AS (
  SELECT 
    source,
    ROUND(100 - ctr_pct, 2) AS lost_on_ctr_pct, 
    ROUND(100 - cr_click_install_pct, 2) AS lost_on_cr_click_install_pct,
    ROUND(100 - cr_install_reg_pct, 2) AS lost_on_cr_install_reg_pct
  FROM metrics_calculation 
),

-- КРОК 4.3 — Обґрунтування витрат Meta та Unit-економіка 
meta_spend_vs_cac_justification AS (
  SELECT
    source,
    ROUND(total_spend / 100, 2) AS total_spend,
    ROUND(cac, 2) AS cac,
    ROUND(ltv, 2) AS ltv,
    ROUND(ltv / NULLIF(cac, 0), 2) AS ltv_to_cac,
    ROUND(ltv - cac, 2) AS net_profit_per_user 
  FROM metrics_calculation
),

-- КРОК 4.4 — Рахуємо LTV/CAC по кожному каналу. Який канал найприбутковіший?
most_profitable_channel AS (
  SELECT 
    source,
    ROUND(total_spend / 100, 2) AS TOTAL_SPEND,
    ROUND(cac, 2) AS CAC,
    ltv AS LTV,
    ROUND(ltv / NULLIF(cac, 0), 2) AS ltv_to_cac,
    ROUND(ltv - cac, 2) AS net_profit_per_user 
  FROM metrics_calculation
)

-- =====================================================================
-- ФІНАЛЬНИЙ ВИВІД РЕЗУЛЬТАТІВ ДЛЯ ПЕРЕВІРКИ
-- =====================================================================
-- ІНСТРУКЦІЯ: Щоб перевірити конкретну метрику, розкоментуйте ОДИН потрібний SELECT (приберіть --)
-- та закоментуйте інші (додайте -- на початку рядка).

-- 1. Перевірка Кроку 4.1: Канал з найнижчим CAC
-- SELECT * FROM the_lowest_cac_channel;

-- 2. Перевірка Кроку 4.2: Втрати та відтік (drop-offs) у воронці конверсій
-- SELECT * FROM the_biggest_drop_offs_in_the_funnel ORDER BY source ASC;

-- 3. Перевірка Кроку 4.3: Обґрунтування витрат Meta та Unit-економіка
-- SELECT * FROM meta_spend_vs_cac_justification ORDER BY net_profit_per_user DESC;

-- 4. Перевірка Кроку 4.4: Найдетальніша оцінка окупності каналів
SELECT * FROM most_profitable_channel ORDER BY ltv_to_cac DESC;