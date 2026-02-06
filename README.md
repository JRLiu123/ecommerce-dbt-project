# Ecommerce Analytics Engineering Project

## Overview

This project builds an end-to-end analytics pipeline using PostgreSQL and dbt.
Raw ecommerce data is transformed into analytics-ready fact tables and consumed by BI dashboards.

## Tech Stack

- PostgreSQL
- dbt (staging, fact models, tests, docs)
- Power BI

## Data Architecture

raw → staging → analytics/mart

## Key Models

- stg_orders
- stg_order_payments
- fact_sales (order-level fact table)

## Data Quality

- Primary key uniqueness and not-null tests
- Source freshness and schema validation via dbt

## How to Run

```bash
dbt run
dbt test
dbt docs generate
```
