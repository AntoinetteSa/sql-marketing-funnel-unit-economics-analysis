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
    (total_spend / NULLIF(total_impressions,0)) * 1000 AS cpm,
    (total_clicks / NULLIF(total_impressions,0)) * 100 AS ctr_pct,
    (total_installs / NULLIF(total_clicks,0)) * 100 AS cr_click_install_pct,
    (total_reg / NULLIF(total_installs,0)) * 100 AS cr_install_reg_pct,
    total_spend/ NULLIF(total_reg,0) AS cac,
  -- Додаємо дані LTV в таблицю
    CASE 
      WHEN source = 'tiktok' THEN 8.50
      WHEN source = 'google' THEN 12.40
      WHEN source = 'meta' THEN 6.20
      ELSE 0 
    END AS ltv
   FROM total_channel_metrics
)

-- Крок 3.2 - Фінальний вивід результату з округленням значень
SELECT 
  source,
  ROUND(total_spend / 100, 2) AS total_spend,
  ROUND(cpm, 2) AS cpm,
  ROUND(ctr_pct, 2) AS ctr_pct,
  ROUND(cr_click_install_pct, 2) AS cr_click_install_pct,
  ROUND(cr_install_reg_pct, 2) AS cr_install_reg_pct,
  ROUND(cac, 2) AS cac,
  ltv, 
  ROUND(ltv / NULLIF(cac, 0), 2) AS ltv_to_cac
FROM metrics_calculation
ORDER BY source;
