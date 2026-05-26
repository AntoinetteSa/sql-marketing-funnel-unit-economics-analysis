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

--Крок 3 — Метрики по каналу за весь період (Додаємо групування за місяцем)
monthly_channel_metrics AS (
  SELECT
    source,
    DATE_TRUNC(date, MONTH) AS month,
    SUM(daily_spend) AS total_spend,
    SUM(daily_impressions) AS total_impressions,
    SUM(daily_clicks) AS total_clicks,
    SUM(daily_installs) AS total_installs,
    SUM(daily_reg) AS total_reg
  FROM daily_metrics
  GROUP BY source, month
),

-- Крок 3.1 — Розрахунок фінальних маркетингових та продуктових метрик
metrics_calculation AS (
  SELECT 
    source,
    month,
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
FROM monthly_channel_metrics
),

-- КРОК 4 — АНАЛІЗ 

--Крок 4.1 - Розбиваємо CAC по місяцях, щоб перевірити чи змінювалась ефективність каналів протягом кампанії?
cac_by_month AS (
SELECT 
    source,
    month,
    ROUND(cac, 2) AS CAC
FROM metrics_calculation
)

-- Результат
SELECT * 
FROM cac_by_month
ORDER BY month ASC;