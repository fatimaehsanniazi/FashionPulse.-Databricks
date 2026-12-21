# FashionPulse – Project Proposal

**Platform:** Databricks Free Edition
**Technologies:** PySpark, Delta Lake, Databricks SQL, GitHub

## Problem

E-commerce businesses collect large amounts of browsing data, but raw clickstream records are hard to interpret. FashionPulse turns them into tables and a dashboard that a business user can explore.

## Objectives

- Ingest clickstream, customer and product data into Databricks.
- Store raw, cleaned and analytical data in Delta tables.
- Analyse engagement, product interest and customer segments.
- Identify signs of disengagement.
- Present the results in an interactive dashboard.

## How the scope changed

The proposal was written before the data was inspected. Profiling showed that some questions cannot be answered with the files available.

| Original question | Outcome |
|---|---|
| Which customers are most active or inactive? | Not possible: the clickstream has no customer ID. Platform activity is reported instead. |
| Which products and categories attract the most attention? | Answered using cart adds. Views have no product ID. |
| What separates highly engaged customers from others? | Not possible without customer activity. Customers are segmented by profile. |
| Which customers may be at risk? | Replaced by monthly activity-drop signals by platform and event type. |
