# Dream Homes NYC: Real Estate Market Analytics

Which brokerages represent the most homes for sale in New York City? How does their inventory compare with their licensed workforce? Where are there many listings relative to the number of registered offices?

Dream Homes NYC is a real estate agency serving New York, New Jersey, and Connecticut. For this project, we focused on its NYC market. Housing listings told us where homes were advertised and at what price; state licensing records told us which firms, people, and offices were registered. We connected the two sources in **PostgreSQL**, using **Python** for data preparation and **Metabase** for executive dashboards.

[Read the project report](docs/project-report.pdf) · [View the ER diagram](docs/entity-relationship-diagram.pdf) · [Explore the ETL notebook](notebooks/nyc-real-estate-etl.ipynb) · [Try a SQL query](sql/top-brokerages.sql)

## What we found

| Business question | Result from the project snapshot | What it means for the agency |
| --- | --- | --- |
| Which brokerages led on listings? | Compass ranked first with **436** matched listings, followed by EXP Realty with **91**. Of 4,586 loaded listings, 2,493 could be linked to a registered brokerage (54.36%). | Compass is a useful competitor to study. The ranking describes matched listings; it is not a citywide share of completed sales. |
| How can staffing be compared across firms? | Licensing records include both people and businesses, and a person can be associated with multiple offices. We counted distinct licensed people and compared each firm’s listings per licensed person. | Managers can compare firms of different sizes. The ratio does not identify which agent handled a listing or measure individual productivity. |
| Where should the agency investigate an office? | Every ZIP code with listings in the dashboard also had at least one recorded office. | Start with ZIP codes that have more listings per office, then verify locations, demand, and local costs before choosing a site. |

The listings had no shared brokerage ID with the license register, so we standardized names and used unambiguous matches. We retained listings without a firm match for geographic analysis where a location was available. Asking values represent advertised prices, not sale proceeds.

## Dashboards

| Market Overview | Staffing & Expansion |
| --- | --- |
| [![Market Overview dashboard](docs/market-overview.png)](docs/market-overview.png) | [![Staffing and Expansion dashboard](docs/staffing-and-expansion.png)](docs/staffing-and-expansion.png) |
| Compare listing counts, asking prices, and brokerage share by borough. | Compare licensed people, office coverage, and listings per office by ZIP code. |

Click either image for the full-size screenshot from the report. Analysts can investigate the underlying records in pgAdmin or Python.

## Data and database design

| Source | Original project extract | Local filename |
| --- | ---: | --- |
| [New York Housing Market — Kaggle](https://www.kaggle.com/datasets/nelgiriyewithana/new-york-housing-market) | 4,801 listing records | `NY-House-Dataset.csv` |
| [Active Real Estate Salespersons and Brokers — New York State](https://data.ny.gov/d/yg7h-zjbf) | 145,993 licensing records | `real_estate_licenses.csv` |

The [11-table schema](sql/schema.sql) keeps properties, listings, addresses, and boroughs separate from offices, agents, and licenses. A brokerage connects the listing and licensing sides; a bridge table records the offices associated with a license. The notebook cleans the source files, loads parent tables before dependent tables, and checks keys, counts, and unmatched records. Its final borough correction also consults the [NYC PLUTO ZIP/borough reference](https://data.cityofnewyork.us/d/64uk-42ks).

## Run it locally

1. Install PostgreSQL and create a **new, empty database** named `dream_homes` (or specify its name with `PGDATABASE`). The notebook creates the tables itself. If you already ran `sql/schema.sql` to explore the schema, use another empty database for the notebook.
2. Download the two CSVs above. Put them in [local-data/](local-data/) using the exact filenames in the table. The raw extracts are not included.
3. From the repository root, in your Python environment, run:

   ```bash
   python -m pip install -r requirements.txt
   python -m jupyterlab notebooks/nyc-real-estate-etl.ipynb
   ```

4. Run the cells in order using that environment. Enter your PostgreSQL username and password when prompted. The defaults are `localhost`, port `5432`, and database `dream_homes`; optional environment settings are `PGHOST`, `PGPORT`, `PGDATABASE`, `PGUSER`, and `PGPASSWORD`.
5. After the load, open [sql/top-brokerages.sql](sql/top-brokerages.sql) in pgAdmin’s Query Tool against the same database. Its top result in the original snapshot was Compass. Additional queries and interpretations are in the [report](docs/project-report.pdf).

**Reproducing the analysis:** The notebook reflects the team’s original source snapshots and row order. Before loading a newer extract, review the manual address matches and the license-type mapping. The final borough correction needs internet access; the CSV table export occurs **before** that correction, so query PostgreSQL for the corrected results or rerun the export cell afterward. Notebook outputs are cleared in this public copy; the report preserves the recorded results and dashboard views.

## Team

Aruyel Nurbekova · Agustina Kohen · Matthew Jiang · Dylan Kattou  
Columbia University | APAN PS5310 SQL
