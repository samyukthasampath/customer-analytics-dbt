\# Customer Analytics Pipeline using dbt



\## Overview

This project builds a production-style analytics pipeline using dbt to transform raw customer data into business-ready metrics for churn and revenue analysis.



\## Architecture

Raw Data → Staging → Intermediate → Mart



\- raw\_customers (seed)

\- stg\_customers (cleaned data)

\- int\_customer\_metrics (customer-level metrics)

\- mart\_customer\_summary (business KPIs)



\## Key Metrics

\- Customer churn rate

\- Monthly revenue

\- Estimated lifetime value

\- Customer segmentation analytics



\## Tech Stack

\- dbt-core

\- DuckDB

\- SQL

\- Git/GitHub



\## Features

\- Layered dbt architecture

\- Data quality tests (not\_null, unique)

\- Modular SQL transformations

\- dbt lineage tracking



\## How to run

```bash

dbt seed

dbt run

dbt test



