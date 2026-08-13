# Data Warehouse & OLAP

Data Warehouse & OLAP is an individual university project developed as part of the Information Systems 2 course at the University of Belgrade, School of Electrical Engineering.

The project focuses on designing and implementing a data warehouse for an e-commerce system and preparing analytical data for OLAP processing.

## Project Overview

The source system represents an online marketplace with users, products, categories, orders, order items, shopping carts, and product reviews.

The data warehouse was designed using a dimensional star schema to support analysis of:

- Number and value of sold products
- Sales by product category
- Sales over time
- Sales by customer gender and age
- Sales by customer and seller location
- Number of product reviews
- Average review ratings
- Review analysis by time, product, customer characteristics, and seller

## Features

- Operational relational database implemented in MySQL
- Dimensional data warehouse based on a star schema
- Initial full ETL loading
- Incremental ETL loading
- Data preparation for testing incremental loads
- OLAP logical schema
- MDX analytical queries
- Test data for operational and warehouse databases

## ETL Process

The data warehouse is populated using Pentaho Data Integration (Kettle). The loading process supports both full and incremental data loading.

### Dimension Loading

Dimension tables are populated from the operational database as part of the initial ETL process.

![Dimension loading](slike/dimenzije.png)

### Fact Table Loading

After loading the required dimensions, the corresponding fact tables are populated with transactional and analytical data.

![Fact table loading](slike/fact.png)

### Full ETL Job

The complete Kettle job coordinates the transformations required for the initial full loading of the data warehouse.

![Full ETL job](slike/job-totalno.png)

### Incremental Loading

After the initial full load, subsequent executions use an incremental loading process to add newly available operational data without performing a complete reload of the warehouse.

Additional operational data and SQL scripts are included to demonstrate and test the incremental loading process.

## OLAP Analysis

The OLAP layer was created using Mondrian Schema Workbench.

MDX queries were prepared for analyses such as:

- Sales value by product category and year
- Number of sold products by seller location
- Number of reviews by month
- Average rating by category and seller location
- Minimum and maximum rating by seller

## Technologies

- MySQL
- MySQL Workbench
- Pentaho Data Integration (Kettle)
- Mondrian Schema Workbench
- SQL
- MDX

## Project Structure

- `punjenje/` - Kettle transformations and jobs for full and incremental data loading
- `upiti/` - analytical queries and related files
- `slike/` - screenshots of the ETL process
- `operativna-struktura.sql` - operational database schema
- `operativna-podaci-totalno.sql` - initial operational database data
- `operativna-dodatno-inkrementalno.sql` - additional data used to test incremental loading
- `skladiste-struktura.sql` - data warehouse schema
- Additional SQL scripts for full and incremental loading

## Project Information

- Individual university project
- Course: Information Systems 2
- University of Belgrade, School of Electrical Engineering

## Author

Nera Mihajlović