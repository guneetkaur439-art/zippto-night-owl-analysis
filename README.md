# Zippto Night Owl — Data Analyst Submission

## Overview
Analysis of Zippto's **Night Owl** late-night delivery window (**00:00–04:00 IST**), launch cutoff (**2026-09-28 00:00:00 IST**), and unit economics (**22% gross margin after discounts**, **INR 7.00 packaging/order**, **INR 2,300.00/store-night**).

## Environment & Ingestion Note
Local MySQL Workbench ingestion hit persistent `LOCAL INFILE` restrictions (**Error 2068**). All Q1–Q12 metrics in `REPORT.md` were computed and cross-checked in Python/Pandas on Google Colab from `orders.csv` (`340,249` raw rows -> `316,981` cleaned delivered orders), with `queries.sql` provided as the SQL reference.

## Deliverables
- `queries.sql` — Q1–Q12 SQL queries & canonical city mapping
- `REPORT.md` — Executive summary, verified metrics, data-quality findings, and recommendations
- `summary_results.json` — Machine-readable Colab output
