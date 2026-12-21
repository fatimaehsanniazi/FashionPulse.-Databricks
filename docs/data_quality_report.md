# FashionPulse – Data Quality Report

## Summary

- All rows from the three source files reach Silver: 895,203 events, 100,000 customers and 44,446 products.
- No rows were rejected and no duplicate keys were found.
- All 27 validation checks in `07_pipeline_validation` passed.

The results come from a full run of the `fashionpulse_pipeline` job in Databricks on 20 December 2026, starting from an empty schema. They are stored in `pipeline_validation_results`. A separate run in open-source Apache Spark gave the same row counts.

## Row reconciliation

| Dataset | Bronze | Silver | Rejected | Duplicates removed |
|---|---:|---:|---:|---:|
| Clickstream | 895,203 | 895,203 | 0 | 0 |
| Customers | 100,000 | 100,000 | 0 | 0 |
| Products | 44,446 | 44,446 | 0 | 0 |

## Gold checks

| Check | Gold | Silver |
|---|---:|---:|
| Events in `gold_customer_engagement` | 895,203 | 895,203 |
| Failed bookings | 31,767 | 31,767 |
| Cart adds | 6,598 | 6,598 |
| Units added to carts | 9,049 | 9,049 |
| Searches | 15,308 | 15,308 |
| Customers | 100,000 | 100,000 |
| Events in `gold_disengagement_risk` (complete months) | 895,191 | 895,191 |

## Issues found and how they are handled

| Issue | Evidence | Handling |
|---|---|---|
| No customer ID in the clickstream | No matching column or metadata field; every session has one event | Engagement is reported for the platform only |
| No churn label | Not present in any file | Activity-drop signals are used instead of churn prediction |
| Clickstream appears to be a sample | `_c0` reaches 12.8 million, but there are only 895,203 rows | No funnel or conversion rates are calculated |
| Bookings dominate | 737,902 of 895,203 events (82%) | Event types are shown separately |
| `item_price` is unclear | It does not rise with quantity and differs for the same product | Only the average is stored; no revenue is calculated |
| Doubtful birthdates | 5,180 customers joined before age 13 | Rows are kept and flagged with `joined_under_13` |
| Keyword case differs | `T-Shirt` and `T-shirt` are separate in the source | Keywords are lower-cased in `gold_search_demand` |
| Partial months | June 2016 has 1 event and August 2022 has 11 | Both are excluded from disengagement signals |
| Missing product attributes | 15 colours, 21 seasons, 317 usages and 7 names | Filled with "Unknown" in Silver |
| Missing product year | 1 product | Kept as null |

## Limitations

- The data is synthetic. Findings show what the pipeline can do and do not describe real customers.
- Some Gold signals rest on small counts. Cart adds fell to 25 on mobile in June 2022, for example, so percentage changes can look dramatic.
- A fall in the last months may come from how the sample was taken, not from a change in behaviour.
