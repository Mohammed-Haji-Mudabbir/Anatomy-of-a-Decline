# Anatomy of a Decline — Stack Overflow Q&A Analysis

## Project overview
A PostgreSQL-based forensic analysis of Stack Overflow Q&A activity, covering January 1, 2015 through April 1, 2024. The full dataset contains 37,541,972 posts, 22,484,235 users, and 6,552,590 post links.

## Modules
- M0: Data quality audit
- M1: Time-series analysis
- M2: Technology and tag analysis
- M3: Contributor analysis
- M4: Answer quality and response latency
- M5: Duplicate-link analysis
- M6: Query performance benchmarking and indexing
- M7: Validation tests

## Headline findings (complete years 2015–2023)
- Questions peaked at 2,197,266 in 2016 and declined to 954,742 in 2023 (~56.5%).
- Unanswered share increased from 12.81% in 2015 to 36.77% in 2023.
- Average answer score declined from 2.88 in 2015 to 0.78 in 2023.
- Median first-answer time increased from 0.58 hours in 2015 to 2.02 hours in 2023.
- Python overtook JavaScript in yearly tag counts in 2019.
- Active contributors peaked at 1,069,058 in 2020 and fell to 749,465 in 2023.
- The top 10% of named answer contributors generated 74.48% of answers (owner ID 0 excluded).
- 758,058 duplicate-type post links were recorded.

## Performance results
See `m6_benchmark_comparison.csv`. Three selective lookups improved substantially after adding date, owner, and parent indexes. The post-type count remained a parallel sequential scan; the analytical join was slightly slower after indexing. Do not claim universal optimization.

## Validation and caveats
- Primary-key uniqueness: zero duplicate IDs across posts, users, and postlinks.
- Staging/core row counts reconciled exactly.
- Post type 7 was added to the valid-type list after inspecting the single matching record.
- The full posts dataset is time-bounded. M7 found 8,797,979 accepted-answer references and 1,460,874 answer-parent references without matching records inside `full_core`. These are unresolved referential gaps; some may refer to posts outside the time window. Do not label them all as data corruption or assume all are explained by scope without further evidence.
- 2024 is partial and must not be compared with complete calendar years.
- Observational trends do not establish causation.
- Median is preferred to mean for response latency due to extreme outliers.

## Reproduction
Use PostgreSQL 17. Keep development scripts and full-data adapted scripts separate. Full-data scripts target `full_core` and `full_staging`; development scripts target `core` and `staging`. Preserve the raw SQL result text files alongside the scripts.

## Deliverables in this package
- `Anatomy_of_a_Decline_Executive_Report.pdf`
- `annual_key_metrics.csv`
- `m6_benchmark_comparison.csv`
- `charts/` (four PNG charts)
