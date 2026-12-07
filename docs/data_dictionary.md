
# FashionPulse – Data Dictionary

This document describes the columns, inferred Spark data types, and observed meanings of the three datasets used in the FashionPulse project.

The data types reflect the initial schema inference performed in Databricks. Descriptions are based on column names, sample records, and initial data profiling.

## 1. Clickstream Dataset

**Source file:** `click_stream.csv`  
**Total Records:** 895,203  
**Total Columns:** 7

| Column Name | Spark Data Type | Description |
|---|---|---|
| `_c0` | Integer | Unique integer identifier associated with each clickstream record. All 895,203 records have distinct, non-null values. Its original source-level meaning has not been verified. |
| `session_id` | String | Identifier associated with a browsing session. All 895,203 records contain distinct session IDs; each observed session is associated with exactly one event. |
| `event_name` | String | Name or category of the recorded user event, such as BOOKING, CLICK, or ADD_TO_CART. |
| `event_time` | Timestamp | Date and time when the event occurred. |
| `event_id` | String | Unique identifier assigned to a clickstream event. All 895,203 records have distinct, non-null event IDs. |
| `traffic_source` | String | Traffic source or platform category, such as MOBILE or WEB. |
| `event_metadata` | String | Event-specific information stored as a string containing key-value data. Examples include payment status, search keywords, and product-related details. |

### 1.1 Event Metadata Observations

The metadata structure varies by event type:

| Event Type | Observed Metadata Fields |
|---|---|
| ADD_TO_CART | `product_id`, `quantity`, `item_price` |
| BOOKING | `payment_status` |
| SEARCH | `search_keywords` |
| Other observed event types | Metadata is null in the inspected records. |

The `product_id` field in ADD_TO_CART metadata provides a confirmed relationship with the product dataset's `id` column. All 6,598 ADD_TO_CART records matched existing product IDs, with zero unmatched records.

### 1.2 Identifier Observations

- `_c0` contains 895,203 distinct, non-null integer values, ranging from 1 to 12,833,600.
- `event_id` contains 895,203 distinct, non-null values.
- `session_id` contains 895,203 distinct, non-null values.
- Each observed `session_id` occurs once in the dataset.
- Both `_c0` and `event_id` uniquely identify records in the supplied dataset. Their original source-level relationship has not been established.

## 2. Customer Dataset

**Source file:** `customer.csv`  
**Total Records:** 100,000  
**Total Columns:** 15

| Column Name | Spark Data Type | Description |
|---|---|---|
| `customer_id` | Integer | Unique identifier assigned to each customer. |
| `first_name` | String | Customer's first name. |
| `last_name` | String | Customer's last name. |
| `username` | String | Customer's account username. |
| `email` | String | Customer's email address. |
| `gender` | String | Customer's recorded gender category. |
| `birthdate` | Date | Customer's date of birth. |
| `device_type` | String | Type of device or operating platform used by the customer, such as iOS or Android. |
| `device_id` | String | Identifier associated with the customer's device. |
| `device_version` | String | Device or operating-system version information. |
| `home_location_lat` | Double | Latitude coordinate of the customer's home location. |
| `home_location_long` | Double | Longitude coordinate of the customer's home location. |
| `home_location` | String | Geographic region or location associated with the customer. |
| `home_country` | String | Country associated with the customer's home location. |
| `first_join_date` | Date | Date when the customer first joined or registered on the platform. |

## 3. Product Dataset

**Source file:** `product.xlsx`  
**Total Records:** 44,446  
**Total Columns:** 10

| Column Name | Spark Data Type | Description |
|---|---|---|
| `id` | Long | Unique identifier assigned to each product. |
| `gender` | String | Target gender category associated with the product. |
| `masterCategory` | String | Main product category, such as Apparel, Accessories, or Footwear. |
| `subCategory` | String | More specific classification within the main product category. |
| `articleType` | String | Specific type of product or article. |
| `baseColour` | String | Primary colour associated with the product. |
| `season` | String | Season associated with the product, such as Summer, Fall, Winter, or Spring. |
| `year` | Double | Year associated with the product record. |
| `usage` | String | Intended usage or occasion of the product, such as Casual or Formal. |
| `productDisplayName` | String | Display name or descriptive title of the product. |

## 4. Data Quality Notes

The initial inspection identified the following missing values.

### 4.1 Clickstream

- `event_metadata`: 135,395 missing values (15.12%).
- All other columns contain no missing values.

### 4.2 Customer

- No missing values were identified in any column.

### 4.3 Product

| Column | Missing Values |
|---|---:|
| `baseColour` | 15 |
| `season` | 21 |
| `year` | 1 |
| `usage` | 317 |
| `productDisplayName` | 7 |

No exact duplicate records, repeated IDs, or null IDs were detected in any of the three datasets.

## 5. Relationship Identification and Limitations

1. **Clickstream identifiers:** Both `_c0` and `event_id` are unique across all clickstream records. Their original source-level relationship has not been verified.
2. **Session behaviour:** All `session_id` values are distinct, with one event per session in the supplied dataset. The current data does not demonstrate multi-event sessions.
3. **Customer relationship:** No `customer_id` or `user_id` field was found in the inspected clickstream columns or metadata. A direct relationship between clickstream records and customer records has not been established.
4. **Product relationship:** The `product_id` field in ADD_TO_CART metadata matches the product dataset's `id` column. All 6,598 ADD_TO_CART records matched existing product IDs, with zero unmatched records.
5. **Event metadata:** Metadata is stored as a string and contains event-specific key-value information. Its structure may need to be parsed during Silver-layer processing.
6. Missing values will be investigated and handled during the Silver-layer transformation stage rather than being removed during Bronze ingestion.

---

**Project:** FashionPulse – E-Commerce Customer Analytics Platform  
**Platform:** Databricks  
**Processing Framework:** Apache Spark / PySpark
