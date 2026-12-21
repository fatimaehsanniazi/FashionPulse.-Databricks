# FashionPulse – Architecture

FashionPulse is a batch pipeline on Databricks Free Edition. It follows the Medallion Architecture: raw data in Bronze, cleaned data in Silver, and analysis-ready tables in Gold.

## Data flow

```mermaid
flowchart LR
    subgraph Source["Source files (Unity Catalog Volume)"]
        A1[click_stream.csv]
        A2[customer.csv]
        A3[product.xlsx]
    end
    subgraph Bronze
        B1[bronze_clickstream]
        B2[bronze_customers]
        B3[bronze_products]
    end
    subgraph Silver
        S1[silver_clickstream]
        S2[silver_customers]
        S3[silver_products]
    end
    subgraph Gold
        G1[gold_customer_engagement]
        G2[gold_product_performance]
        G5[gold_search_demand]
        G3[gold_customer_segments]
        G4[gold_disengagement_risk]
    end
    A1 --> B1 --> S1
    A2 --> B2 --> S2
    A3 --> B3 --> S3
    S3 -. validates product IDs .-> S1
    S1 --> G1
    S1 --> G2
    S3 --> G2
    S1 --> G5
    S2 --> G3
    S1 -. reference date .-> G3
    S1 --> G4
    Gold --> V[07_pipeline_validation]
    Gold --> D[Databricks dashboard]
```

## Services used

| Layer | Databricks feature | Format |
|---|---|---|
| Source storage | Unity Catalog Volume `workspace.fashionpulse.raw_data` | CSV, Excel |
| Ingestion and processing | Notebooks with PySpark on serverless compute | – |
| Table storage | Unity Catalog managed tables in `workspace.fashionpulse` | Delta |
| Automation | Databricks Job `fashionpulse_pipeline`, defined in `databricks.yml` | Batch |
| Serving | Databricks SQL and an AI/BI dashboard | – |
| Version control | GitHub | – |

## Pipeline

| Order | Notebook | Output |
|---:|---|---|
| 1 | `01_data_ingestion` | Three Bronze tables |
| 2 | `02_data_cleaning` | Three Silver tables and three rejected-row tables |
| 3 | `03_customer_analytics` | `gold_customer_engagement` |
| 3 | `04_product_analytics` | `gold_product_performance`, `gold_search_demand` |
| 3 | `05_customer_segmentation` | `gold_customer_segments` |
| 3 | `06_disengagement_risk` | `gold_disengagement_risk` |
| 4 | `07_pipeline_validation` | `pipeline_validation_results` |

Notebooks with the same order number do not depend on each other, so the job runs them in parallel. If validation fails, the job fails.

## Design decisions

| Decision | Reason |
|---|---|
| Engagement is measured for the platform, not per customer | The clickstream has no customer ID, and each session holds one event. Assigning customers at random would make the results meaningless. |
| Segments use tenure, age, region and device | These are the only customer attributes available without activity data. |
| Disengagement signals replace churn prediction | The dataset has no churn label. |
| Product popularity means cart adds | Only ADD_TO_CART events carry a product ID. |
| No revenue figures | `item_price` does not rise with quantity and varies for the same product, so its meaning is unclear. |
| Dates are measured against the last event date | Results stay the same whenever the pipeline runs. |
| Tables are fully rebuilt on each run | The source is a fixed 163 MB snapshot, so incremental loading adds complexity without benefit. |
| Tables are not partitioned | They are small, and partitioning would create many tiny files. |

## Security

- Names, email addresses, usernames and device IDs stop at Bronze. They are excluded from Silver, Gold and the dashboard.
- The code contains no passwords, tokens or workspace addresses.
- Raw data files are not stored in GitHub.

## Cost

The project uses Databricks Free Edition only. To stay within its quotas, run the job when needed instead of on a frequent schedule, and stop compute after a demo.

## Adding customer-level analysis later

[Version 2 of the dataset](https://zenodo.org/records/21817919) lists a fourth file, `transactions.csv`, but its files are restricted. If access is granted and the file links sessions to customers, join it in Silver and add customer-level activity to Gold. The current tables would not need to change.
