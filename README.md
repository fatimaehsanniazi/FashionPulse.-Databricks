
# FashionPulse – E-Commerce Customer Analytics Platform

## 1. Project Overview

FashionPulse is a data analytics project developed using **Databricks** to explore e-commerce customer behaviour, product performance, and customer engagement.

The project integrates customer, product, and clickstream datasets to build a structured analytics platform using the **Medallion Architecture (Bronze, Silver, and Gold)**.

The goal is to transform raw e-commerce data into meaningful insights that can help understand customer activity, product interests, purchasing patterns, and potential customer disengagement.

## 2. Project Objectives

- Integrate customer, product, and clickstream datasets.
- Build a data pipeline using the Medallion Architecture.
- Perform data cleaning, validation, and transformation.
- Analyze customer engagement and product performance.
- Identify customer segments and potential disengagement patterns.
- Develop interactive dashboards to communicate business insights.

## 3. Dataset

The project uses the Fashion E-Commerce Customer Churn dataset.

**Source:** [Zenodo – Fashion E-Commerce Customer Churn Dataset](https://zenodo.org/records/21805972)

The dataset contains three files:

| Dataset | Description |
|---|---|
| `click_stream.csv` | Records of e-commerce events such as bookings, searches, clicks, and cart additions. |
| `customer.csv` | Customer demographic, device, and location information. |
| `product.xlsx` | Product details including category, colour, season, and product name. |

## 4. Technology Stack

- **Databricks Free Edition:** Data processing platform.
- **Apache Spark / PySpark:** Distributed data processing.
- **Delta Lake:** Storage and management of data tables.
- **Python:** Data analysis and transformation.
- **Spark SQL:** Analytical queries.
- **Databricks SQL:** Dashboard development.
- **GitHub:** Version control and team collaboration.

## 5. Setup Instructions

Follow these steps to set up FashionPulse in your own Databricks Free Edition workspace.

### Step 1: Get the Project Files

1. Open this GitHub repository.
2. Download the repository using **Code → Download ZIP**, or clone it using Git.
3. Extract the downloaded ZIP file.
4. Locate the `notebooks` and `docs` folders.

### Step 2: Set Up Databricks

1. Log in to [Databricks Free Edition](https://www.databricks.com/learn/free-edition).
2. Open your workspace.
3. Navigate to Catalog Explorer.
4. Use the `workspace` catalog, if available, or select a catalog you have access to.
5. Create a schema named `fashionpulse`.
6. Inside the schema, create a Volume named `raw_data`.

The expected structure is:

```text
workspace
└── fashionpulse
    └── raw_data
```

### Step 3: Download and Upload the Datasets

Download the original datasets from:

[Zenodo – Fashion E-Commerce Customer Churn Dataset](https://zenodo.org/records/21805972)

Upload the following three files into the `raw_data` Volume:

- `click_stream.csv`
- `customer.csv`
- `product.xlsx`

The expected Volume path is:

```text
/Volumes/workspace/fashionpulse/raw_data/
```

### Step 4: Import the Notebook

1. Open your Databricks workspace.
2. Navigate to Workspace.
3. Import `01_data_ingestion.ipynb` from the downloaded repository.
4. Attach the notebook to an available compute resource, if required.

### Step 5: Configure Dataset Paths

Make sure the notebook uses the correct Volume path:

```python
RAW_PATH = "/Volumes/workspace/fashionpulse/raw_data/"

clickstream_path = RAW_PATH + "click_stream.csv"
customer_path = RAW_PATH + "customer.csv"
product_path = RAW_PATH + "product.xlsx"
```

If you use a different catalog or schema, update the paths accordingly.

### Step 6: Install Required Libraries

The product dataset is an Excel file. Install the required library in your notebook:

```python
%pip install openpyxl
```

### Step 7: Run the Notebook

Run the cells in `01_data_ingestion.ipynb` sequentially.

The notebook performs:

- Dataset loading.
- Schema and record inspection.
- Initial data quality assessment.
- Identifier and relationship investigation.
- Preparation for Bronze Delta table creation.

### Step 8: Continue the Pipeline

After completing the ingestion notebook, proceed with the remaining project stages:

1. Bronze layer
2. Silver layer
3. Gold layer
4. Dashboard development

Refer to the project documentation for dataset descriptions, column definitions, and investigation findings.

**Important:** Each team member must upload the original datasets and execute the notebooks in their own Databricks workspace. GitHub shares project code and documentation, but does not automatically synchronize Databricks Volumes, schemas, or Delta tables between separate workspaces.

## 6. Project Architecture

The project follows the Medallion Architecture.

| Layer | Purpose |
|---|---|
| Bronze | Store the original datasets in Delta tables while preserving raw data. |
| Silver | Clean, validate, standardize, and transform the data. |
| Gold | Create business-level analytical tables for reporting and insights. |

### Planned Gold Tables

- `gold_customer_engagement` – Customer activity and engagement analysis.
- `gold_product_performance` – Product popularity and performance insights.
- `gold_customer_segments` – Customer segmentation based on available behavioural and demographic attributes.
- `gold_disengagement_risk` – Indicators of potentially disengaged customers.

## 7. Initial Dataset Investigation

Initial profiling was performed to understand the structure and quality of the datasets.

| Dataset | Records | Columns |
|---|---:|---:|
| Clickstream | 895,203 | 7 |
| Customer | 100,000 | 15 |
| Product | 44,446 | 10 |
| **Total** | **1,039,649** | **32** |

### Key Findings

- All three datasets were checked for missing values, duplicate records, and identifier uniqueness.
- No exact duplicate rows or repeated identifiers were detected.
- Clickstream data contains eight event types, with BOOKING being the most frequent.
- MOBILE accounts for the majority of recorded traffic.
- Each `session_id` occurs only once in the supplied clickstream dataset.
- The original meaning of the `_c0` identifier remains unverified.
- Product IDs extracted from ADD_TO_CART event metadata successfully matched all 6,598 corresponding records in the product dataset.
- A direct relationship between clickstream records and customer IDs has not yet been established.

## 8. Repository Structure

```text
FashionPulse/
│
├── notebooks/
│   └── 01_data_ingestion.ipynb
│
├── docs/
│   ├── data_dictionary.md
│   └── dataset_documentation.md
│
└── README.md
```

## 9. Team Contributions

The project is being developed collaboratively by three team members.

| Member | Responsibilities |
|---|---|
| Fatima Ehsan Niazi | Data ingestion, Bronze layer, initial profiling, and dataset documentation. |
| Mehreen Raheel | Silver and Gold layers, data transformation, customer analytics, and product analysis. |
| Khadija Faisal | Dashboard development, integration, pipeline validation, and project presentation. |

## 10. Current Progress

- [x] Dataset selection and exploration.
- [x] Databricks workspace and schema setup.
- [x] Raw dataset upload to Unity Catalog Volume.
- [x] Initial data ingestion and profiling.
- [x] Data quality and identifier investigation.
- [x] Product relationship validation.
- [ ] Bronze Delta table creation and verification.
- [ ] Silver layer development.
- [ ] Gold analytical tables.
- [ ] Dashboard development.
- [ ] Final testing and presentation.

## 11. Documentation

Additional project documentation:

- [Data Dictionary](docs/data_dictionary.md)
- [Dataset Documentation](docs/dataset_documentation.md)

---

**FashionPulse – Turning E-Commerce Data into Actionable Insights.**
