# sql-marketing-funnel-unit-economics-analysis
SQL data analysis project focused on marketing funnel performance, raw data deduplication, and unit economics evaluation for acquisition channels (Meta, Google, TikTok).

________________________________________

[🇺🇸 English Version](#-english-version) | [🇺🇦 Українська версія](#-українська-версія)
________________________________________
## 🌍 English Version
### 📌 Project Overview
This project focuses on processing raw marketing data, calculating key performance metrics for user acquisition channels (Meta, Google, TikTok), and evaluating unit economics. The main goal is to identify bottleneck stages in the conversion funnel and optimize marketing budget allocation based on data-driven business insights.

### 🛠️ Tech Stack
* **SQL** (Google BigQuery)
* **Advanced SQL Techniques:** Window Functions (`ROW_NUMBER() OVER`), Safe Division (`NULLIF`), Date Truncation (`DATE_TRUNC`), `CASE WHEN` Statements, complex grouping, and multi-step CTE data filtering.

### 📂 Repository Structure
* `scripts/Final_results_metrics_calculation.sql` — the foundational script for raw data deduplication, initial cleaning, and calculation of the overall analytical matrix.
* `scripts/Channel_efficiency_monthly_trends.sql` — dedicated script focusing on monthly tracking, data aggregation by months, and CAC cohort trend analysis.
* `scripts/Marketing_performance_analysis.sql` — the main comprehensive script containing the sequential business queries, evaluation of unit economics (LTV/CAC), and profit margins by channel.

---

### 📊 Overall Marketing Metrics (Final View)
After deduplication and data aggregation, the following analytical matrix was generated:

| Source | Total Spend ($) | CPM ($) | CTR (%) | CR Click->Install (%) | CR Install->Reg (%) | CAC ($) | LTV ($) | LTV/CAC |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Google** | 15,199.92 | 40.00 | 0.80 | 36.94 | 95.94 | 14.12 | 12.40 | 0.88 |
| **Meta** | 49,921.41 | 14.00 | 1.20 | 39.99 | 93.98 | 3.10  | 6.20  | 2.00 |
| **TikTok** | 14,417.69 | 22.00 | 1.50 | 30.96 | 87.96 | 5.39  | 8.50  | 1.58 |

---

### 🔍 Business Questions & Data Insights

#### 1. Which channel has the lowest CAC?
* **Answer:** **Meta** has the lowest user acquisition cost with a CAC of **$3.10**.

#### 2. Where are the biggest drop-offs in the funnel — which stage has the worst conversion rate?
* **Answer:** The largest absolute volume of users is lost at the **CTR (Click-Through Rate)** stage, where we lose approximately 99% of the audience. Conversely, the conversion from install to registration (`cr_install_reg_pct`) is the most efficient, with minimal losses of around 4% to 12%.
* *Business Insight:* From a conversion optimization perspective, the critical bottleneck is the **Click-to-Install** stage, where over 60% of already interested users are lost.

#### 3. Meta spends ~3.3x more than TikTok and Google combined. Is this high spending justified from a CAC perspective?
* **Answer:** **Yes, it is fully justified.** Even though Meta's budget is the highest ($49,921.41), this channel serves as the primary driver for profitable scaling. 
* *Efficiency:* Meta delivers a record-low CAC ($3.10), making it the cheapest acquisition source.
* *Payback Rule (LTV > CAC):* While Meta users have the lowest individual value (LTV = $6.20), the cheap acquisition ensures that every dollar invested doubles (LTV/CAC = 2.0).
* *Net Profit:* The company generates **+$3.10** of net profit per user. At this volume of spend, Meta yields the main share of profit for the business.

#### 4. Profitability Evaluation (LTV/CAC) by Channel
* **Answer:** **Meta** is the most profitable channel (calculated within the `most_profitable_channel` table).
* *Meta:* ROI/Payback ratio is **2.0** (doubling the ad spend) with a net profit per user of **+$3.10**. It maintains high efficiency at the maximum scale of spending.
* *TikTok:* Steady positive performance with an LTV/CAC ratio of **1.58** and a net profit of **+$3.11** per user.
* *Google:* **Unprofitable channel.** The payback ratio is only **0.88**. The company loses **-$1.72** on every acquired user because the аnormally high CAC ($14.12) exceeds its LTV ($12.40).

#### 5. CAC Breakdown by Month & Trends
* **Answer:** Channel efficiency remains stable throughout the campaign without any anomalies or sharp spikes.
* *Meta:* Consistently maintains the lowest and most profitable CAC monthly (around 3.10–3.11).
* *TikTok:* Displays flat, steady performance within the ~5.39–5.43 range, consistently operating in profit.
* *Google:* Shows no major shifts, holding an abnormally high acquisition cost (~14.12–14.32) that permanently exceeds its LTV.

________________________________________
## 🇺🇦 Українська версія

### 📌 Опис проєкту
Цей проєкт присвячений обробці сирих маркетингових даних, розрахунку ключових метрик воронки для каналів залучення (Meta, Google, TikTok) та оцінці юніт-економіки. Головна мета — виявлення «вузьких місць» у конверсіях та оптимізація маркетингового бюджету на основі аналітичних висновків.

### 🛠️ Використані технології
* **SQL** (Google BigQuery)
* **Advanced SQL Techniques:** Віконні функції (`ROW_NUMBER() OVER`), безпечне ділення (`NULLIF`), часова агрегація (`DATE_TRUNC`), конструкції `CASE WHEN`, складні багатокрокові CTE-групування та фільтрація даних.

### 📂 Структура репозиторію
* `scripts/Final_results_metrics_calculation.sql` — базовий скрипт для дедублікації сирих даних, первинного очищення та розрахунку підсумкової аналітичної вітрини.
* `scripts/Channel_efficiency_monthly_trends.sql` — спеціалізований скрипт для помісячного трекінгу, агрегації даних за місяцями та аналізу динаміки показників CAC.
* `scripts/Marketing_performance_analysis.sql` — основний комплексний скрипт, що містить покрокові рішення бізнес-питань, розрахунок юніт-економіки (LTV/CAC) та оцінку прибутковості каналів.

---

### 📊 Загальні маркетингові метрики (Фінальна вітрина)
Після проведення дедублікації та агрегації даних за допомогою SQL було сформовано таку вітрину:

| Source | Total Spend ($) | CPM ($) | CTR (%) | CR Click->Install (%) | CR Install->Reg (%) | CAC ($) | LTV ($) | LTV/CAC |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Google** | 15,199.92 | 40.00 | 0.80 | 36.94 | 95.94 | 14.12 | 12.40 | 0.88 |
| **Meta** | 49,921.41 | 14.00 | 1.20 | 39.99 | 93.98 | 3.10  | 6.20  | 2.00 |
| **TikTok** | 14,417.69 | 22.00 | 1.50 | 30.96 | 87.96 | 5.39  | 8.50  | 1.58 |

---

### 🔍 Бізнес-питання та аналітичні висновки

#### 1. Який канал має найнижчий CAC?
* **Відповідь:** Найнижчу вартість залучення користувача має канал **Meta** (CAC = $3.10).

#### 2. Де найбільші втрати у воронці — на якому етапі найгірша конверсія?
* **Відповідь:** Найбільші втрати у воронці відбуваються на етапі клікабельності (CTR), де ми втрачаємо близько 99% аудиторії, що є нормою для холодного трафіку. При цьому етап конверсії з інсталу в реєстрацію (`cr_install_reg_pct`) є найефективнішим — втрати там мінімальні й становлять близько 4–12%.
* *Аналітичний акцент:* З погляду бізнес-оптимізації, критичним вузьким місцем є етап **клік-інстал**, де втрачається понад 60% вже зацікавленого трафіку.

#### 3. META витрачає в ~3.3x більше ніж TikTok і Google. Чи виправдано це з точки зору CAC?
* **Відповідь:** **Так, повністю виправдано.** Попри те, що бюджет Meta є найбільшим ($49,921.41), цей канал є головним драйвером прибуткового масштабування проєкту.
* *Ефективність:* Meta показує рекордно низьку вартість залучення клієнта (CAC = $3.10), що робить цей канал найдешевшим серед усіх джерел.
* *Правило окупності (LTV > CAC):* Хоча користувачі з Meta мають найнижчу цінність (LTV = $6.20), за рахунок супердешевого залучення кожен вкладений долар подвоюється (LTV/CAC = 2.0).
* *Чистий прибуток:* З кожного залученого користувача компанія отримує **+$3.10** чистого прибутку. При такому масштабі витрат Meta генерує основний обсяг прибутку для бізнесу.

#### 4. Розрахунок окупності (LTV/CAC) по кожному каналу
* **Відповідь:** Найприбутковішим каналом є **Meta** (розрахунок проведено у таблиці `most_profitable_channel`).
* *Meta:* Коефіцієнт окупності становить **2.0** (кожен вкладений долар подвоюється), а чистий прибуток на користувача становить **+$3.10**. Канал тримає ефективність на найбільшому масштабі витрат.
* *TikTok:* Демонструє стабільний середній результат. Окупність **1.58**, чистий прибуток на користувача: **+$3.11**.
* *Google:* **Збитковий канал.** Окупність становить лише **0.88**. Компанія втрачає **-$1.72** на кожному користувачі через аномально високий CAC ($14.12), який перевищує його LTV ($12.40).

#### 5. Розбивка CAC по місяцях та оцінка ефективності
* **Відповідь:** Ефективність усіх каналів залишається стабільною протягом усієї кампанії, без різких стрибків та аномалій.
* *Meta* — щомісяця стабільно утримує найнижчий і найвигідніший CAC (близько 3.10–3.11).
* *TikTok* — демонструє рівні показники в межах ~5.39–5.43, стабільно працюючи в плюс.
* *Google* — без змін тримає аномально високу вартість залучення (~14.12–14.32), яка щомісяця стабільно перевищує його LTV.
