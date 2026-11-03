<div align="center">

# Anatomy of a Decline

### A forensic analysis of Stack Overflow's Q&A ecosystem (2015 to April 2024) using PostgreSQL and SQL

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17.10-336791?logo=postgresql&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-1.5.6-FFF000?logo=duckdb&logoColor=black)
![SQL](https://img.shields.io/badge/Language-SQL-blue)
![Rows](https://img.shields.io/badge/Rows%20Processed-66.5M-success)
![Status](https://img.shields.io/badge/Status-Core%20Analysis%20Complete-brightgreen)

**37.5M posts · 22.5M users · 6.55M post links · 8 SQL analytical modules (M0-M7)**


---

## Table of Contents

1. [Introduction](#1-introduction)
2. [Project Overview](#2-project-overview)
3. [Business Problem and Research Questions](#3-business-problem-and-research-questions)
4. [Project Objectives](#4-project-objectives)
5. [Technology Stack](#5-technology-stack)
6. [Dataset Overview and Scale](#6-dataset-overview-and-scale)
7. [Database Architecture](#7-database-architecture)
8. [Project Folder Structure](#8-project-folder-structure)
9. [Data Extraction and PostgreSQL Pipeline](#9-data-extraction-and-postgresql-pipeline)
10. [Detailed SQL Module Explanations (M0 to M7)](#10-detailed-sql-module-explanations-m0-to-m7)
11. [Key Analytical Findings with Actual Numbers](#11-key-analytical-findings-with-actual-numbers)
12. [SQL Performance Optimization and Benchmarks](#12-sql-performance-optimization-and-benchmarks)
13. [Data Validation and Quality Checks](#13-data-validation-and-quality-checks)
14. [Visualizations and Charts](#14-visualizations-and-charts)
15. [Methodology and Important Limitations](#15-methodology-and-important-limitations)
16. [How to Run the Project](#16-how-to-run-the-project)
17. [Key Skills Demonstrated](#17-key-skills-demonstrated)
18. [Final Conclusion](#18-final-conclusion)

---

## 1. Introduction

**Anatomy of a Decline** is an SQL-first analytics case study that investigates what happened to Stack Overflow's question-and-answer ecosystem between **January 2015 and April 1, 2024**.

The project was framed as an assignment from Stack Overflow's management team to a Data Analyst:

> _"Investigate what happened to our Q&A ecosystem, identify changes in user activity, understand which technologies are declining, and investigate whether contributors are leaving the platform."_

DuckDB extracts selected columns from Parquet files, and **PostgreSQL 17.10** is the primary analytical database. It holds **66,548,797 imported rows** across the full dataset. Eight SQL modules (M0â€“M7) cover data auditing, time-series activity, technology trends, contributor concentration, answer quality and latency, duplicate-link relationships, performance optimization, and validation.

> **Scope note.** This project reports observed patterns and associations. It does **not** claim to prove that any single cause, including ChatGPT or any other external platform, caused Stack Overflow's decline. See [Section 15](#15-methodology-and-important-limitations).

---

## 2. Project Overview

| Item                      | Detail                                                                                     |
| ------------------------- | ------------------------------------------------------------------------------------------ |
| **Project**               | Anatomy of a Decline: Stack Overflow (2015â€“2024)                                           |
| **Primary database**      | PostgreSQL 17.10 (`anatomy_of_a_decline`)                                                  |
| **Extraction engine**     | DuckDB 1.5.6 (Parquet to CSV)                                                              |
| **Data window**           | January 1, 2015 to **April 1, 2024** (2024 is partial-year)                                |
| **Entities**              | Posts, Users, PostLinks                                                                    |
| **Full dataset imported** | 37,541,972 posts Â· 22,484,235 users Â· 6,552,590 post links                                 |
| **Analytical modules**    | M0â€“M7 (8 modules), executed on the **full dataset**                                        |
| **Deliverables**          | SQL scripts, result files, charts, annual metrics CSV, benchmark CSV, executive report PDF |

### Headline findings (full dataset)

| #   | Finding                                                       | Evidence                                                                      |
| --- | ------------------------------------------------------------- | ----------------------------------------------------------------------------- |
| 1   | **Annual question volume fell about 56.5% from 2016 to 2023** | 2,197,266 â†’ 954,742 questions                                                 |
| 2   | **Unanswered share rose sharply**                             | 12.81% (2015) â†’ 36.77% (2023)                                                 |
| 3   | **Median first-answer time more than tripled**                | 0.58 h (2015) â†’ 2.02 h (2023)                                                 |
| 4   | **Average answer score fell**                                 | 2.88 (2015) â†’ 0.78 (2023)                                                     |
| 5   | **Answer activity is highly concentrated**                    | Top 10% of named contributors wrote **74.48%** of named contributors' answers |
| 6   | **Indexing gains were workload-specific**                     | Parent lookup 5,214.998 ms â†’ 0.364 ms; the large join got ~2.36% _slower_     |

> 2024 figures cover January 1 to April 1 only and are never mixed into complete-year comparisons.

---

## 3. Business Problem and Research Questions

Stack Overflow's activity changed substantially over the period studied. The project investigates the following areas, with SQL as the primary analytical tool:

| Focus area                 | Question investigated                                                                | Module |
| -------------------------- | ------------------------------------------------------------------------------------ | ------ |
| Data trustworthiness       | Is the dataset complete, consistent and well-typed enough to analyze?                | M0     |
| Platform activity          | How did question volume, unanswered rates and answers per question change over time? | M1     |
| Technology trends          | Which programming technologies gained or lost question share?                        | M2     |
| Contributors               | How many contributors are active, and how concentrated is answering activity?        | M3     |
| Answer quality and latency | Did answer scores and time-to-first-answer change?                                   | M4     |
| Duplicate questions        | How are duplicate and related-post links recorded and distributed?                   | M5     |
| SQL performance            | Which indexing choices measurably improve query performance, and which do not?       | M6     |
| Correctness                | Are the data and results structurally valid and reproducible?                        | M7     |

---

## 4. Project Objectives

- Transform a large-scale public dataset into a **reproducible, SQL-driven investigation**.
- Design and operate a PostgreSQL database with separated development and full-data schemas.
- Build a Parquet â†’ DuckDB â†’ CSV â†’ PostgreSQL migration pipeline for a 66.5M-row dataset.
- Quantify changes in activity, answer quality, response latency, contributor concentration and technology mix.
- Measure query performance before and after indexing, and report where indexing did _not_ help.
- Validate data integrity and report unresolved relationship gaps rather than hiding them.
- Present findings with explicit limitations and no unsupported causal claims.

---

## 5. Technology Stack

| Technology           | Role in the project                                                               |
| -------------------- | --------------------------------------------------------------------------------- |
| **PostgreSQL 17.10** | Primary analytical database: staging, cleaning, analysis, indexing, validation    |
| **DuckDB 1.5.6**     | Extraction engine: reads source Parquet files and exports selected columns to CSV |
| **SQL**              | Data preparation, analysis, performance testing and validation                    |
| **Git / GitHub**     | Version control and portfolio publication                                         |
| **Windows CMD**      | Command-line execution                                                            |

Python, Power BI, dbt and Docker were **not** part of the core analytical workflow.

---

## 6. Dataset Overview and Scale

**Source:** the public [ClickHouse Stack Overflow dataset](https://clickhouse.com/docs/fr/get-started/sample-datasets/stackoverflow), hosted as Parquet files ([directory](https://datasets-documentation.s3.eu-west-3.amazonaws.com/stackoverflow/parquet/)). Posts are organized by year (e.g. `stackoverflow/parquet/posts/2020.parquet`), alongside `users.parquet` and `postlinks.parquet`.

**Entities used:** Posts, Users, PostLinks.
**Deliberately excluded:** post Body text, Votes, Comments, PostHistory and Badges, since they were not required for the research questions.

### Full dataset (PostgreSQL)

| Table                                            |           Rows |    Exported CSV size (bytes) |
| ------------------------------------------------ | -------------: | ---------------------------: |
| `full_staging.posts` / `full_core.posts`         | **37,541,972** |                5,230,334,229 |
| `full_staging.users` / `full_core.users`         | **22,484,235** |                1,909,710,536 |
| `full_staging.postlinks` / `full_core.postlinks` |  **6,552,590** |                  390,964,037 |
| **Total**                                        | **66,548,797** | **7,531,008,802** (~7.53 GB) |

### Post composition (M0)

| Post type                                               |      Count |
| ------------------------------------------------------- | ---------: |
| Questions                                               | 16,055,694 |
| Answers                                                 | 21,437,911 |
| Other post types (derived: total âˆ’ questions âˆ’ answers) |     48,367 |

Post dates span **January 1, 2015 to April 1, 2024**.

### Development dataset (~5% sample)

| Table               |      Rows |
| ------------------- | --------: |
| `staging.posts`     | 1,876,170 |
| `staging.users`     |   893,997 |
| `staging.postlinks` |   328,525 |

> The development sample was used for query design, testing and debugging. **All findings in this README come from the full dataset** unless explicitly labeled otherwise.

---

## 7. Database Architecture

**Database:** `anatomy_of_a_decline`
**Data directory:** moved to `D:\PostgreSQL\data` to resolve storage constraints on the original C: drive.

Schemas separate development work from full-data processing so the full dataset could be processed independently without disturbing the original workflow.

| Schema         | Purpose                        |
| -------------- | ------------------------------ |
| `staging`      | Development dataset imports    |
| `core`         | Development cleaned tables     |
| `analytics`    | Development analytical objects |
| `full_staging` | Full dataset raw imports       |
| `full_core`    | Full dataset cleaned tables    |

```text
        DuckDB-extracted CSVs
                 â”‚
      â”Œâ”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”´â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”
      â–¼                      â–¼
  staging.*              full_staging.*      â† raw imports (dev ~5% | full)
      â”‚                      â”‚
      â–¼                      â–¼
   core.*                full_core.*         â† typed tables, primary keys, ANALYZE
      â”‚                      â”‚
      â–¼                      â–¼
 analytics.*          M0â€“M7 full-data SQL    â† analysis, benchmarks, validation
                      (outputs/full_data/)
```

**Core design decisions**

- **Staging â†’ core separation:** raw imports stay untouched; cleaned, typed tables are built from them.
- **Typed core tables:** `full_core.posts`, `full_core.users` and `full_core.postlinks` preserve the selected analytical fields using appropriate numeric and date types.
- **Primary keys** were established on the core tables and **`ANALYZE`** was run to refresh planner statistics.
- **Row-count parity** between staging and core was verified (see [Section 13](#13-data-validation-and-quality-checks)).

> An ER diagram is not yet included in the repository; it is listed as an optional improvement.

---

## 8. Project Folder Structure

```text
Anatomy-of-a-Decline/
â”œâ”€â”€ sql/                                      # Original and development SQL scripts
â”œâ”€â”€ scripts/                                  # Extraction and execution scripts
â”œâ”€â”€ docs/                                     # Methodology and performance documentation
â”œâ”€â”€ charts/
â”‚   â”œâ”€â”€ questions_by_year.png
â”‚   â”œâ”€â”€ unanswered_share.png
â”‚   â”œâ”€â”€ average_answer_score.png
â”‚   â””â”€â”€ median_first_answer_hours.png
â”œâ”€â”€ dashboard/                                # Dashboard-related project folder
â”œâ”€â”€ data/                                     # Local datasets and processed imports (not published)
â”œâ”€â”€ outputs/                                  # Analytical results
â”‚   â””â”€â”€ full_data/                            # Full-data SQL scripts and result files (M0â€“M7)
â”œâ”€â”€ annual_key_metrics.csv                    # Annual metrics, complete years 2015â€“2023
â”œâ”€â”€ m6_benchmark_comparison.csv               # M6 baseline vs. optimized timings
â”œâ”€â”€ Anatomy_of_a_Decline_Executive_Report.pdf # Final executive report
â””â”€â”€ README.md
```

The `.gitignore` excludes raw datasets, temporary outputs and unnecessary files while allowing the final analytical CSV deliverables to be tracked. **The original dataset is not stored in this repository.**

---

## 9. Data Extraction and PostgreSQL Pipeline

```mermaid
flowchart LR
    A[Parquet files<br/>ClickHouse S3] --> B[DuckDB 1.5.6<br/>column selection]
    B --> C[CSV exports<br/>7.53 GB total]
    C --> D[(PostgreSQL 17.10<br/>full_staging)]
    D --> E[(full_core<br/>typed tables + PKs + ANALYZE)]
    E --> F[M0â€“M7 SQL modules]
    F --> G[Results, charts,<br/>executive report]
```

### 9.1 Extraction with DuckDB

DuckDB reads the source Parquet files directly and exports **only the columns needed** for the research questions to CSV. Large fields such as the post `Body` are excluded, which keeps the import compact and the analysis focused.

### 9.2 Development-first workflow

A roughly 5% sample was extracted and loaded into the `staging` / `core` / `analytics` schemas first (1,876,170 posts; 893,997 users; 328,525 post links). Query logic was designed and debugged there before the full migration.

### 9.3 Full-data migration

The full extraction produced three CSV files totalling **7,531,008,802 bytes**, imported into `full_staging`, then transformed into `full_core`:

| Entity    | `full_staging` rows | `full_core` rows | Match |
| --------- | ------------------: | ---------------: | :---: |
| Posts     |          37,541,972 |       37,541,972 |  âœ…   |
| Users     |          22,484,235 |       22,484,235 |  âœ…   |
| PostLinks |           6,552,590 |        6,552,590 |  âœ…   |

Core tables use appropriate numeric and date types, have primary keys, and were analyzed with `ANALYZE`.

### 9.4 Historical DuckDB investigation and SQL recovery

Before the PostgreSQL implementation, an original DuckDB-based investigation was conducted and later recovered and organized:

| Item                                       |   Count |
| ------------------------------------------ | ------: |
| Documented investigation steps             | **127** |
| Recovered and organized SQL statements     | **125** |
| Approved analytical query results exported | **108** |

Work completed: backing up the original command history, recovering 125 SQL statements, generating individual SQL files, building a query inventory, classifying queries (analytical, diagnostic, export), identifying duplicate/incorrect/intermediate statements, repairing Query 105 separately, and verifying that approved result files exist and are non-empty.

> **Important distinction:** 127 documented steps and 125 recovered SQL statements are different counts. The project does not claim that every investigation step has a corresponding recovered SQL file. Historical DuckDB outputs are preserved separately from the PostgreSQL implementation.

---

## 10. Detailed SQL Module Explanations (M0 to M7)

All eight modules were executed against the **full dataset**. Full-data scripts and results are preserved under `outputs/full_data/`.

| Module | Theme                             | Investigates                                                            |
| ------ | --------------------------------- | ----------------------------------------------------------------------- |
| **M0** | Data Quality and Audit            | Structure, coverage, missing values, duplicates, post-type distribution |
| **M1** | Time Series and Platform Activity | Yearly questions, unanswered share, answers per question                |
| **M2** | Technology and Tag Analysis       | Tag/technology question share over time                                 |
| **M3** | Contributor Analysis              | Active contributors, reputation, concentration                          |
| **M4** | Answer Quality and Latency        | Answer scores, first-answer response time                               |
| **M5** | Duplicate Question Analysis       | Recorded duplicate/post-link relationships                              |
| **M6** | SQL Performance Optimization      | Index impact on selected queries                                        |
| **M7** | SQL Testing and Validation        | Integrity checks and relationship validation                            |

### M0: Data Quality and Audit

**Purpose:** Establish whether the imported data is trustworthy before any analysis.

- Confirms scale: 37,541,972 posts, 22,484,235 users, 6,552,590 post links.
- Confirms date coverage: January 1, 2015 to April 1, 2024.
- Establishes post-type composition: 16,055,694 questions and 21,437,911 answers.
- Investigates missing values, duplicate relationships and post-type distributions.

**Contribution:** Fixes the factual baseline that every later module builds on.

### M1: Time Series and Platform Activity

**Purpose:** Measure how question volume, unanswered rates and answer activity changed.

- Aggregates questions by year and computes the **unanswered-question share** per year.
- Tracks **answers per question** (1.432 in 2015 â†’ 1.095 in 2023).
- Treats 2024 as partial-year (through April 1) and reports it separately.

**Reveals:** Question volume peaked around 2015â€“2016 and fell steadily; the unanswered share jumped most sharply in 2023.

### M2: Technology and Tag Analysis

**Purpose:** Identify shifts in programming-language and technology activity.

- Parses pipe-delimited tag strings with PostgreSQL **`REGEXP_SPLIT_TO_TABLE`**.
- **Correction recorded:** the original tag-parsing approach was fixed so tags split properly, because incorrect parsing would distort tag counts and shares.
- Computes per-year question shares by technology.

**Reveals:** Python overtook JavaScript in question volume in 2019; Python's share rose from 6.23% (2015) to 16.69% (2022), then 13.62% (2023); React activity peaked in 2020.

### M3: Contributor Analysis

**Purpose:** Examine contributor participation, reputation patterns and the concentration of answering.

- Counts active contributors by year, and compares answer activity and scores across reputation groups.
- **Concentration analysis:** measures the share of answers produced by the top 10% of named contributors.
- **Correction recorded:** the concentration calculation was corrected, and **user ID 0 was excluded** because it does not represent an identifiable individual.

**Reveals:** Active contributors rose through 2020, then declined. Average reputation of new users declined substantially. Higher-reputation groups generally had higher average answer scores. The top 10% of named contributors wrote 74.48% of named contributors' answers.

### M4: Answer Quality and Response Latency

**Purpose:** Evaluate community feedback on answers and speed of first response.

- Summarizes answer-score distribution (average, median, positive/zero/negative counts) and average score by year.
- Computes first-answer latency for questions that received answers, using the **median as the primary measure**, because the average (452.67 h) is distorted by extreme delays.
- Compares accepted and non-accepted answer scores.
- An answer-parent-date **partial index** created here is reused in M6.

**Reveals:** Scores declined each year, and median first-answer time rose from 0.58 h to 2.02 h (2015 to 2023).

### M5: Duplicate Question Analysis

**Purpose:** Characterize duplicate relationships recorded in `PostLinks`.

- Counts links by link type (type 1: 5,794,532; type 3: 758,058).
- Counts questions marked as duplicates (671,414) and distinct linked original questions (323,810).
- Examines duplicate relationships by year and checks for self-links and missing linked IDs.

**Limitation:** These are _recorded duplicate-link relationships_, not a complete census of every duplicate question on the platform.

### M6: SQL Performance Optimization

**Purpose:** Measure, not assume, the effect of indexing on selected PostgreSQL queries.

- Adds three indexes: `full_posts_creation_date_idx`, `full_posts_owner_user_idx`, `full_posts_parent_id_idx`, and reuses the M4 answer-parent-date partial index.
- Benchmarks five queries (date range, post-type count, owner lookup, parent lookup, join) before and after, and inspects execution plans.

**Reveals:** Large gains for selective lookups, a modest gain for one aggregate, and a slight regression for the large join. See [Section 12](#12-sql-performance-optimization-and-benchmarks).

### M7: SQL Testing and Validation

**Purpose:** Check data consistency, structural integrity and analytical assumptions.

- Tests for duplicate primary-key values, invalid post types, null scores, negative answer counts, answers with missing parent IDs, records outside the selected date window, staging/core row-count consistency, and accepted-answer relationships.
- Surfaced unresolved referential gaps and documented them as limitations.

See [Section 13](#13-data-validation-and-quality-checks).

---

## 11. Key Analytical Findings with Actual Numbers

_All values below are from the **full dataset**. 2024 (marked \*) covers January 1 to April 1 only._

### 11.1 Annual metrics

| Year   |   Questions | Unanswered share | Avg. answer score | Median first-answer (hours) |
| ------ | ----------: | ---------------: | ----------------: | --------------------------: |
| 2015   |   2,190,962 |           12.81% |              2.88 |                        0.58 |
| 2016   |   2,197,266 |           14.53% |              2.76 |                        0.65 |
| 2017   |   2,112,254 |           15.98% |              2.56 |                        0.69 |
| 2018   |   1,884,953 |           17.06% |              2.39 |                        0.79 |
| 2019   |   1,762,223 |           17.25% |              2.05 |                        0.87 |
| 2020   |   1,864,300 |           18.11% |              1.70 |                        0.91 |
| 2021   |   1,544,929 |           19.57% |              1.46 |                        1.03 |
| 2022   |   1,351,280 |           21.35% |              1.08 |                        1.22 |
| 2023   | **954,742** |       **36.77%** |          **0.78** |                    **2.02** |
| 2024\* |     192,785 |           47.49% |              0.51 |                        2.34 |

### 11.2 Platform activity

- Annual question volume declined **â‰ˆ56.5% from 2016 (2,197,266) to 2023 (954,742)**.
- Answers per question fell from **1.432 (2015) to 1.095 (2023)**.
- The unanswered share rose from 12.81% (2015) to 21.35% (2022), then jumped to **36.77% in 2023**.

### 11.3 Technology trends

- **Python overtook JavaScript** in question volume in **2019** and continued to lead through 2023.
- Python's question share: **6.23% (2015) â†’ 16.69% (2022) â†’ 13.62% (2023)**.
- React activity peaked in **2020**.

### 11.4 Contributor concentration (excluding user ID 0)

| Metric                                 |     Result |
| -------------------------------------- | ---------: |
| Named contributors                     |  2,498,336 |
| Total answers by named contributors    | 21,209,787 |
| Top 10% contributor count              |    249,834 |
| Answers by top 10%                     | 15,798,032 |
| **Share of named-contributor answers** | **74.48%** |

Active contributor counts increased through 2020 and subsequently declined; the average reputation of new users declined substantially over the observed period.

### 11.5 Answer quality

| Metric                 |     Result |
| ---------------------- | ---------: |
| Total answers          | 21,437,911 |
| Average answer score   |       2.13 |
| Median answer score    |          1 |
| Positive-score answers | 11,827,613 |
| Zero-score answers     |  9,064,237 |
| Negative-score answers |    546,061 |

Accepted answers had higher average scores than non-accepted answers.

### 11.6 Response latency

| Metric                       |         Result |
| ---------------------------- | -------------: |
| Questions with answers       |     13,119,639 |
| Average first-answer time    |   452.67 hours |
| **Median first-answer time** | **0.83 hours** |

The mean is heavily skewed by extreme delays, so the **median is the representative measure** of typical response time.

### 11.7 Duplicate relationships

| Metric                             |    Result |
| ---------------------------------- | --------: |
| Link type 1                        | 5,794,532 |
| Link type 3                        |   758,058 |
| Questions marked as duplicates     |   671,414 |
| Distinct linked original questions |   323,810 |

> These findings describe **observed patterns and associations**. They do not independently establish why Stack Overflow declined.

---

## 12. SQL Performance Optimization and Benchmarks

Module M6 measured selected full-dataset queries before and after adding indexes.

**Indexes added:** `full_posts_creation_date_idx`, `full_posts_owner_user_idx`, `full_posts_parent_id_idx`. The existing answer-parent-date partial index from M4 was also used.

### Benchmark results

| Query           | Baseline (ms) | Optimized (ms) | Change             |
| --------------- | ------------: | -------------: | ------------------ |
| Date range      |     4,638.023 |        411.392 | **91.1% faster**   |
| Post type count |     5,458.954 |      4,679.760 | **14.3% faster**   |
| Owner lookup    |     4,956.134 |         11.563 | **â‰ˆ99.77% faster** |
| Parent lookup   |     5,214.998 |          0.364 | **â‰ˆ99.99% faster** |
| Join            |    21,534.266 |     22,041.888 | **â‰ˆ2.36% slower**  |

Raw timings are in [`m6_benchmark_comparison.csv`](m6_benchmark_comparison.csv).

### Execution-plan observations

- **Several optimized queries used index-only scans.**
- The **post-type count continued to use a parallel sequential scan**, which explains its limited (14.3%) gain.
- The **join remained a parallel hash join with substantial temporary-file activity**, and it did not benefit from the added indexes.

### Interpretation

Indexing produced major gains for **selective lookup patterns** (owner and parent lookups) and a substantial gain for a date-range filter. It did **not** improve every query: the aggregate improved only modestly and the large join was marginally slower. The results demonstrate **workload-specific optimization, not universal speedups**.

> Other optimization techniques named in the original project plan (for example partitioning, BRIN comparisons and materialized views) are **not** reported as completed in the final project record, and no results are claimed for them here.

---

## 13. Data Validation and Quality Checks

### 13.1 Checks performed (M7)

- Duplicate primary-key values
- Invalid post types
- Null scores
- Negative answer counts
- Answers with missing parent IDs
- Records outside the selected date window (2015-01-01 to 2024-04-01)
- Staging vs. core row-count consistency
- Accepted-answer relationships

### 13.2 Issue investigated and resolved

An initially flagged **post type 7** was investigated and found to be a legitimate **Stack Exchange Moderator Nomination**. The valid post-type list was corrected to include types 7 and 8. The final validation reported **zero invalid post types**.

### 13.3 Row-count reconciliation

Staging and core row counts match exactly for posts (37,541,972), users (22,484,235) and post links (6,552,590).

### 13.4 Unresolved referential gaps (documented limitations)

| Gap                                                                                    |         Count |
| -------------------------------------------------------------------------------------- | ------------: |
| Accepted-answer references with no corresponding answer record in the selected dataset | **8,797,979** |
| Answers whose parent question record is absent                                         | **1,460,874** |

These gaps may partly reflect the dataset's selected date coverage, **but the project does not claim they are fully explained**, nor does it interpret them as confirmed corruption. Validation therefore separates **structural checks that passed** from **relationship gaps that remain limitations**.

### 13.5 Result reproducibility

Final results are produced by preserved SQL scripts under `outputs/full_data/`, and the approved historical DuckDB results were verified to exist and be non-empty.

> The original project plan proposed reconciling top-tag counts against figures published in the ClickHouse documentation. The final project record does not report the outcome of that comparison, so no claim is made here.

---

## 14. Visualizations and Charts

Charts cover **complete calendar years 2015â€“2023**; partial-year 2024 is not mixed into these comparisons.

|               Annual question volume               |            Unanswered question share             |
| :------------------------------------------------: | :----------------------------------------------: |
| ![Questions by year](charts/questions_by_year.png) | ![Unanswered share](charts/unanswered_share.png) |

|                   Average answer score                   |                  Median first-answer time (hours)                  |
| :------------------------------------------------------: | :----------------------------------------------------------------: |
| ![Average answer score](charts/average_answer_score.png) | ![Median first-answer hours](charts/median_first_answer_hours.png) |

ðŸ“„ **Executive report:** [`Anatomy_of_a_Decline_Executive_Report.pdf`](Anatomy_of_a_Decline_Executive_Report.pdf)
ðŸ“Š **Annual metrics:** [`annual_key_metrics.csv`](annual_key_metrics.csv)

---

## 15. Methodology and Important Limitations

### 15.1 Methodology summary

1. **Extract** selected columns from Parquet with DuckDB (no Body text).
2. **Stage** raw data in PostgreSQL, then build **typed core tables** with primary keys and refreshed statistics.
3. **Develop** on a ~5% sample; **run final analysis on the full dataset**.
4. **Analyze** across eight modules (M0â€“M7) using SQL.
5. **Benchmark** indexing effects with before/after timings and execution plans.
6. **Validate** structure and relationships, and **document** gaps rather than suppress them.

### 15.2 Limitations

| Limitation                      | Implication                                                                                                                                                       |
| ------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Partial-year 2024**           | Data end on **April 1, 2024**. 2024 values (192,785 questions; 47.49% unanswered; etc.) are not comparable to full years.                                         |
| **Dataset period**              | Coverage is January 2015 to April 2024; earlier history is outside the analysis.                                                                                  |
| **Pre-existing decline**        | Annual question volume was already falling before late 2022 (2,197,266 in 2016 â†’ 1,351,280 in 2022), so the later decline cannot be attributed to a single event. |
| **No causal claims**            | Results are observed patterns and associations; they do not prove that ChatGPT or any other platform caused the decline.                                          |
| **Deleted posts**               | Deleted posts are absent from public dumps, creating possible survivorship bias.                                                                                  |
| **Unresolved referential gaps** | 8,797,979 accepted-answer references lack an answer record; 1,460,874 answers lack a parent question record. Causes are not conclusively established.             |
| **Duplicate-link counts**       | They reflect recorded relationships, not a complete census of duplicates.                                                                                         |
| **Latency measure**             | The mean first-answer time (452.67 h) is skewed; the median (0.83 h) is the primary measure.                                                                      |
| **User ID 0**                   | Excluded from named-contributor analysis as non-individual.                                                                                                       |
| **Sample vs. full data**        | The ~5% development sample was used for development only; reported findings are full-dataset.                                                                     |
| **Performance results**         | Timings are from one specific hardware/software environment, and gains apply only to the tested queries.                                                          |

### 15.3 Scope clarification

The original project plan described additional techniques and analyses, including weekly time-series and counterfactual modeling, regression functions, difference-in-differences, recursive duplicate-chain traversal with cycle handling, partitioning, BRIN indexes and materialized views. The final project record does **not** document them as completed deliverables, so **this README does not claim them**. The documented M1 analysis is yearly, and the documented M5 analysis is link-count based.

---

## 16. How to Run the Project

> Repository: [https://github.com/Mohammed-Haji-Mudabbir/Anatomy-of-a-Decline](https://github.com/Mohammed-Haji-Mudabbir/Anatomy-of-a-Decline)

### 16.1 Prerequisites

- **PostgreSQL 17.x** (the project used 17.10)
- **DuckDB CLI** (the project used 1.5.6)
- **Git**
- Windows command line (the project was developed on Windows with CMD)
- Sufficient free disk space: the exported CSVs alone total ~7.53 GB. The final database footprint was not recorded in the project documentation, so measure it rather than assume it.

### 16.2 Steps

**1. Clone the repository**

```bash
git clone https://github.com/Mohammed-Haji-Mudabbir/Anatomy-of-a-Decline.git
cd Anatomy-of-a-Decline
```

**2. Obtain the source data** (not included in the repository)

Download the Parquet files from the [ClickHouse Stack Overflow dataset directory](https://datasets-documentation.s3.eu-west-3.amazonaws.com/stackoverflow/parquet/): the yearly Posts files (e.g. `posts/2020.parquet`), `users.parquet` and `postlinks.parquet`.

**3. Create the database and schemas**

```sql
CREATE DATABASE anatomy_of_a_decline;

-- inside anatomy_of_a_decline
CREATE SCHEMA staging;
CREATE SCHEMA core;
CREATE SCHEMA analytics;
CREATE SCHEMA full_staging;
CREATE SCHEMA full_core;
```

**4. Extract selected columns with DuckDB**

Use the extraction scripts in [`scripts/`](scripts/) to read the Parquet files and export Posts, Users and PostLinks to CSV (excluding the post `Body`).

**5. Import and build tables**

Import the CSVs into `full_staging`, then build `full_core.posts`, `full_core.users` and `full_core.postlinks` with typed columns and primary keys, and run `ANALYZE`. Development-sample equivalents use `staging` and `core`.

**6. Run the modules**

Execute the full-data SQL for M0â€“M7 from [`outputs/full_data/`](outputs/full_data/) and the supporting scripts in [`sql/`](sql/).

**7. Verify your run against the documented reference values**

| Check                                                 |                 Expected |
| ----------------------------------------------------- | -----------------------: |
| `full_staging.posts` / `full_core.posts` rows         |               37,541,972 |
| `full_staging.users` / `full_core.users` rows         |               22,484,235 |
| `full_staging.postlinks` / `full_core.postlinks` rows |                6,552,590 |
| Questions                                             |               16,055,694 |
| Answers                                               |               21,437,911 |
| Post date range                                       | 2015-01-01 to 2024-04-01 |
| Top-10% named-contributor answer share                |                   74.48% |
| Median first-answer time (all years)                  |               0.83 hours |

If your numbers differ, investigate the extraction or import step before interpreting results.

> **Note on benchmarks:** M6 timings depend on hardware, configuration, caching and data layout. Expect the _relative_ pattern (large gains for selective lookups; little or none for the large join) rather than identical millisecond values.

---

## 17. Key Skills Demonstrated

| Area                           | Evidence in this project                                                                                                         |
| ------------------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| **PostgreSQL administration**  | Native Windows deployment, data directory relocation, multi-schema architecture                                                  |
| **Large-scale data migration** | Parquet â†’ DuckDB â†’ CSV â†’ PostgreSQL for **66.5M rows** with row-count reconciliation                                             |
| **Schema design**              | Staging/core separation, typed tables, primary keys, `ANALYZE`                                                                   |
| **Analytical SQL**             | Time-series aggregation, share calculations, cohort-style contributor metrics, concentration analysis                            |
| **Text parsing in SQL**        | Tag extraction with `REGEXP_SPLIT_TO_TABLE`, including bug identification and correction                                         |
| **Robust statistics**          | Median vs. skewed mean for latency                                                                                               |
| **Query optimization**         | Index design (including a partial index), execution-plan reading, before/after benchmarking with honest reporting of regressions |
| **Data validation**            | Integrity checks, root-causing a false positive (post type 7), documenting unresolved referential gaps                           |
| **Analytical rigor**           | Partial-year handling, sample vs. full-data separation, no unsupported causal claims                                             |
| **Engineering practice**       | Query recovery (125 SQL statements), result inventory, Git/GitHub publication, reproducible scripts                              |
| **Communication**              | Charts, executive report, documented methodology and limitations                                                                 |

---

## 18. Final Conclusion

Across 37.5 million posts, 22.5 million users and 6.55 million post links, the full-data PostgreSQL analysis shows a consistent pattern in Stack Overflow's Q&A ecosystem between 2015 and early 2024:

- **Question volume fell â‰ˆ56.5%** from 2016 to 2023.
- **Unanswered share nearly tripled**, from 12.81% to 36.77%.
- **Median time to first answer rose** from 0.58 to 2.02 hours.
- **Average answer scores fell** from 2.88 to 0.78.
- **Answering is concentrated**: the top 10% of named contributors wrote 74.48% of named contributors' answers.
- **Technology mix shifted**: Python overtook JavaScript in question volume in 2019.
- **Indexing helped selectively**: lookups improved by more than 99%, while a large join became slightly slower, which is why performance claims must be tied to specific workloads.

These are **observed patterns and associations**. Because the analysis is observational, begins its decline well before late 2022, and contains documented survivorship and referential limitations, it **does not prove why** the decline occurred or attribute it to any single cause.

**Repository:** [https://github.com/Mohammed-Haji-Mudabbir/Anatomy-of-a-Decline](https://github.com/Mohammed-Haji-Mudabbir/Anatomy-of-a-Decline)

---

<div align="center">
