# Zippto Night Owl — Executive Report

## Headline Metrics (Colab / Pandas Verified)
- **Cleaned Delivered Orders (Q1):** 316,981 (from 340,249 raw rows)
- **Night Order Share Since Launch (Q3):** 16.91%
- **Night AOV / GMV (Q4):** INR 474.18
- **Night On-Time Delivery % (Q5):** 79.67%
- **Night Contribution Margin / Order (ex store-night cost, Q6):** INR 48.65
- **Night Store-Nights:** 895 (Fixed cost @ INR 2,300: INR 2058500.0)
- **Night Net CM After Store Cost:** INR -1628679.45
- **Night Repeat Rate (Q8):** 39.53%

## Key Data-Quality Findings
1. **City Aliasing:** Raw `city` values contain casing and naming variants (`Bengaluru`/`Bangalore`/`Blr`, `Mumbai`/`Bombay`, `Gurugram`/`Gurgaon`, `Hyderabad`/`Hyd`) that inflate fragmented groupbys unless normalized.
2. **Timestamp TZ Alignment:** `created_at` required UTC-to-IST (`Asia/Kolkata`) normalization before applying the `2026-09-28 00:00:00` launch cutoff and `00:00–04:00` night window.
3. **Fixed-Cost Sensitivity:** Even with positive per-order contribution margin before store overhead, store-night utilization determines whether late-night operations break even.

## Q9–Q12 & Experiment Notes
Append exact experiment lift and remaining question outputs from `summary_results.json` / `questions.md` before final submission.
