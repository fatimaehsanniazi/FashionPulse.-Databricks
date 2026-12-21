
# FashionPulse – Dataset Documentation

## 1. Project Overview

FashionPulse is an e-commerce customer analytics platform developed using Databricks. It uses customer information, product catalog data, and clickstream events to explore customer engagement, product interests, customer segmentation, and disengagement patterns.

This project uses three datasets:

- Clickstream Data
- Customer Data
- Product Data

## 2. Dataset Source

**Source:** [Zenodo – Fashion E-Commerce Customer Churn Dataset](https://zenodo.org/records/21805972)

**Licence:** Creative Commons Attribution 4.0 International (CC BY 4.0)  
**Author:** Rhisa Adika Putri, Binus University  
**DOI:** 10.5281/zenodo.21805972 (version 1, used in this project)

The data is **synthetic**. The publisher states in [version 2](https://zenodo.org/records/21817919) that it contains no real customer, transaction or e-commerce activity. Version 2 also lists a `transactions.csv` file, but its files are restricted and are not used here.

The downloaded dataset contains three files:

| File | Format | File Size |
|---|---|---:|
| click_stream.csv | CSV | 135.0 MB |
| customer.csv | CSV | 26.1 MB |
| product.xlsx | Excel | 2.2 MB |
| **Total** | | **163.3 MB** |

## 3. Dataset Descriptions

### 3.1 Clickstream Dataset

**File:** `click_stream.csv`

This dataset contains recorded e-commerce user interactions and events.

| Attribute | Details |
|---|---|
| Total Records | 895,203 |
| Total Columns | 7 |
| Format | CSV |
| Unique Event Identifier | `event_id` |
| Additional Unique Record Identifier | `_c0` |

**Columns:**

- `_c0`: Unique integer identifier associated with each clickstream record. Its original source-level meaning has not been verified.
- `session_id`: Identifier associated with a browsing session. Every session ID in this dataset is distinct, with one event per session.
- `event_name`: Type of recorded event.
- `event_time`: Timestamp of the event.
- `event_id`: Unique identifier assigned to each event.
- `traffic_source`: Traffic source or platform category.
- `event_metadata`: Additional event-specific information stored as a string.

**Observed Event Types:**

| Event | Records |
|---|---:|
| BOOKING | 737,902 |
| HOMEPAGE | 45,912 |
| CLICK | 31,304 |
| SCROLL | 27,089 |
| ITEM_DETAIL | 20,507 |
| SEARCH | 15,308 |
| PROMO_PAGE | 10,583 |
| ADD_TO_CART | 6,598 |

**Traffic Sources:**

| Source | Records |
|---|---:|
| MOBILE | 805,552 |
| WEB | 89,651 |

**Identifier Investigation:**

Initial profiling established that:

- `_c0` has 895,203 distinct, non-null integer values, ranging from 1 to 12,833,600.
- `event_id` has 895,203 distinct, non-null values.
- `session_id` has 895,203 distinct, non-null values.
- Every observed `session_id` is associated with exactly one event.
- Both `_c0` and `event_id` uniquely identify records in the supplied dataset, but the original source-level relationship between them is unknown.

**Event Metadata Investigation:**

The inspected metadata samples revealed different fields depending on the event type:

| Event Type | Observed Metadata |
|---|---|
| ADD_TO_CART | `product_id`, `quantity`, `item_price` |
| BOOKING | `payment_status` |
| SEARCH | `search_keywords` |

Metadata is present for BOOKING, SEARCH, and ADD_TO_CART events in the initial profiling results. It is null for HOMEPAGE, CLICK, SCROLL, ITEM_DETAIL, and PROMO_PAGE events.

The `product_id` field in ADD_TO_CART metadata was validated against the product dataset's `id` column. All 6,598 ADD_TO_CART records matched existing product IDs, with zero unmatched records.

### 3.2 Customer Dataset

**File:** `customer.csv`

This dataset contains customer demographic, device, location, and registration information.

| Attribute | Details |
|---|---|
| Total Records | 100,000 |
| Total Columns | 15 |
| Format | CSV |
| Primary Identifier | `customer_id` |

The dataset includes:

- Customer identifiers and basic profile information.
- Gender and birthdate.
- Device type, device ID, and device version.
- Geographic coordinates and home location.
- Country and first registration date.

**Relationship Investigation:**

The clickstream dataset does not contain a `customer_id` or `user_id` field in its inspected columns or metadata. Although it contains `session_id`, each session ID is unique to one event in the supplied data.

Therefore, a direct relationship between clickstream events and customer records has not yet been established.

### 3.3 Product Dataset

**File:** `product.xlsx`

This dataset contains information about products available in the e-commerce catalog.

| Attribute | Details |
|---|---|
| Total Records | 44,446 |
| Total Columns | 10 |
| Format | Excel |
| Primary Identifier | `id` |

The dataset includes:

- Product identifiers and display names.
- Target gender.
- Main and subcategories.
- Article types.
- Base colours.
- Seasons and product years.
- Intended product usage.

**Product Master Category Distribution:**

| Category | Products |
|---|---:|
| Apparel | 21,400 |
| Accessories | 11,289 |
| Footwear | 9,222 |
| Personal Care | 2,404 |
| Free Items | 105 |
| Sporting Goods | 25 |
| Home | 1 |

**Relationship with Clickstream:**

The ADD_TO_CART event metadata contains a `product_id` field, while the product dataset uses `id` as its product identifier.

All 6,598 ADD_TO_CART records were successfully matched to existing product IDs. No unmatched product IDs were found. This confirms the product relationship for the ADD_TO_CART records in the supplied dataset.

## 4. Data Quality Assessment

Initial data-quality checks were performed using PySpark in Databricks.

### 4.1 Record Counts

| Dataset | Total Records |
|---|---:|
| Clickstream | 895,203 |
| Customer | 100,000 |
| Product | 44,446 |
| **Total** | **1,039,649** |

### 4.2 Missing Values

**Clickstream:**

| Column | Missing Values |
|---|---:|
| event_metadata | 135,395 (15.12%) |
| All other columns | 0 |

**Customer:**

No missing values were detected across the 15 columns.

**Product:**

| Column | Missing Values |
|---|---:|
| baseColour | 15 |
| season | 21 |
| year | 1 |
| usage | 317 |
| productDisplayName | 7 |
| All other columns | 0 |

### 4.3 Duplicate Records and Identifiers

No exact duplicate records, repeated identifiers, or null identifiers were detected.

| Dataset | Exact Duplicate Rows | Repeated IDs | Null IDs |
|---|---:|---:|---:|
| Clickstream | 0 | 0 | 0 |
| Customer | 0 | 0 | 0 |
| Product | 0 | 0 | 0 |

### 4.4 Additional Observations

- The clickstream `_c0` column contains 895,203 distinct integer values, ranging from 1 to 12,833,600. It functions as a unique record identifier in the supplied dataset, although its original source-level meaning is unknown.
- The clickstream `event_id` column also contains 895,203 distinct values and serves as a unique event identifier.
- Every clickstream `session_id` is distinct. Each session therefore contains one event in the supplied dataset.
- ADD_TO_CART metadata includes product-related fields such as `product_id`, `quantity`, and `item_price`.
- BOOKING metadata includes `payment_status`, while SEARCH metadata includes `search_keywords`.
- The product Excel file contains an additional title row before the actual column headers. The data was loaded using `header=1`.
- The product `year` column was inferred as a double data type.
- Missing values are retained in the raw datasets for further investigation during the Silver-layer transformation stage.

## 5. Relationship Investigation Summary

The initial investigation identified the following:

| Potential Relationship | Finding |
|---|---|
| `_c0` to clickstream records | Unique record identifier within the dataset |
| `event_id` to clickstream records | Unique event identifier within the dataset |
| `session_id` to multiple events | Not observed; each session ID occurs once |
| Clickstream to customer | No direct customer identifier identified |
| Clickstream `product_id` to product `id` | Confirmed for all 6,598 ADD_TO_CART records |

These findings describe the supplied dataset and do not establish the original source-system design.

## 6. Databricks Storage

The original files were uploaded to a Unity Catalog Volume.

**Catalog:** `workspace`  
**Schema:** `fashionpulse`  
**Volume:** `raw_data`

**Volume Path:**

`/Volumes/workspace/fashionpulse/raw_data/`

Stored files:

- `click_stream.csv`
- `customer.csv`
- `product.xlsx`

## 7. Medallion Architecture

FashionPulse follows the Medallion Architecture.

| Layer | Purpose |
|---|---|
| Bronze | Store the ingested raw datasets as Delta tables while preserving their original records. Perform initial data profiling and document observed characteristics. |
| Silver | Clean, validate, standardize, parse event metadata, and investigate data relationships. |
| Gold | Create analytical tables for customer engagement, product performance, segmentation, and disengagement analysis. |

### Bronze Tables

- `bronze_clickstream`
- `bronze_customers`
- `bronze_products`

The Bronze layer preserves the original records without applying data-cleaning transformations.

## 8. Tools and Technologies

- Databricks Free Edition
- Apache Spark / PySpark
- Delta Lake
- Python
- Pandas
- Unity Catalog

## 9. Current Project Status

The Bronze, Silver and Gold notebooks have been written and validated. The ingestion stage came first. All three source files have been loaded into Spark DataFrames, and initial schema, data-quality, identifier, and relationship investigations have been performed.

The investigation identified unique clickstream record and event identifiers, one event per session in the supplied dataset, and a confirmed product relationship through ADD_TO_CART metadata.

The direct relationship between clickstream records and customers has not been established.

Because of this, the Gold layer reports engagement for the platform as a whole and segments customers by profile. See [architecture.md](architecture.md) for the design decisions and [data_quality_report.md](data_quality_report.md) for the validation results.

---

**Note:** Dataset descriptions and statistics reflect the initial inspection performed during project development. Unverified source-level meanings and relationships are explicitly identified as such.
