# Electronics Vendor Database System

![Database](https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Design](https://img.shields.io/badge/Model-ER_%26_Relational-FF6C37?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-2EA44F?style=for-the-badge)

A complete relational database design and MySQL implementation for an omnichannel electronics retailer (modeled after multi-channel vendors such as Best Buy or Circuit City). This repository covers the full database lifecycle: conceptual Entity-Relationship (ER) modeling, logical relational schema mapping, database creation (DDL), sample data population (DML), and analytical business queries.

---

## Table of Contents

- [About the Database ](#about-the-database-what-it-does)
- [Repository Structure ](#repository-structure-what-is-where)
- [Database Schema Overview](#database-schema-overview)
- [Getting Started](#getting-started)
- [Analytical & Operational Queries](#analytical--operational-queries)
- [Credits & Acknowledgements](#credits--acknowledgements)

---

## About the Database 

This database is engineered to manage and track the core operations of a major electronics vendor, handling everything from overlapping product categories to physical and online fulfillment:

* **Omnichannel Sales & Fulfillment:** Seamlessly tracks both walk-in retail purchases tied to specific physical stores and online e-commerce transactions fulfilled via shipping carriers.
* **Granular Inventory Management:** Independently manages stock levels across physical storefront shelves and central warehousing hubs, with automated tracking for manufacturer restocks.
* **Dynamic Product Categorization:** Supports complex, overlapping product hierarchies (e.g., a "Smart TV" belonging to both *Televisions* and *Smart Home* categories) using associative mapping.
* **Tiered Customer Accounts:** Distinguishes between frequent, contract-based clients billed monthly via account numbers, and infrequent shoppers paying transactionally via saved cards.
* **Logistics & Package Tracking:** Tracks carrier assignments (e.g., USPS, FedEx), tracking numbers, promised delivery dates, and actual delivery dates to monitor supply chain efficiency and lost packages.

---

## Repository Structure 

* **`README.md`** — Repository documentation, architecture overview, setup instructions, and project credits.
* **`ER_diagram.jpg`** — The conceptual Entity-Relationship (ER) diagram illustrating entities, attributes, primary keys, and cardinality relationships.
* **`Relational_model.pdf`** — The logical relational schema diagram (in `dbdiagram.io` format) mapping all 12 tables, column data types, primary keys, and foreign key relationships.
* **`schema_and_data.sql`** — The complete MySQL setup script containing `CREATE TABLE` (DDL) statements with referential integrity constraints and `INSERT` (DML) statements populated with sample US retail data.
* **`test_queries.sql`** — The SQL script containing all analytical, billing, and logistics queries used to validate the database against business requirements.
* **`query_outputs/`** — Directory containing screenshots of the MySQL execution results for every test query.

---

## Database Schema Overview

The logical model consists of **12 normalized tables**:

| Table Name | Entity Type | Primary Key | Foreign Keys | Description |
| :--- | :--- | :--- | :--- | :--- |
| **`CUSTOMER`** | Independent | `c_id` | *None* | Stores buyer details, phone, address, and account/card info. |
| **`STORE`** | Independent | `s_id` | *None* | Physical retail locations with state tracking. |
| **`WAREHOUSE`** | Independent | `w_id` | *None* | Fulfillment center locations. |
| **`PRODUCT`** | Independent | `UPC` | *None* | Electronics inventory catalog (name, brand, base price). |
| **`CATEGORY`** | Independent | `cat_id` | *None* | Product groupings (e.g., Computers, Smartphones). |
| **`PRODUCT_CATEGORY`**| Bridge | `UPC`, `cat_id` | `UPC`, `cat_id` | Maps products to multiple, overlapping categories. |
| **`STORE_STOCK`** | Bridge | `s_id`, `UPC` | `s_id`, `UPC` | Tracks real-time inventory quantity on store shelves. |
| **`WAREHOUSE_STOCK`** | Bridge | `w_id`, `UPC` | `w_id`, `UPC` | Tracks bulk inventory at fulfillment centers. |
| **`SALE_ORDER`** | Dependent | `order_id` | `c_id`, `s_id` | Central transaction record for online and in-store purchases. |
| **`ORDER_ITEM`** | Bridge | `order_id`, `UPC` | `order_id`, `UPC` | Line items for a sale, capturing sold quantity and unit price. |
| **`SHIPMENT`** | Dependent | `ship_id` | `order_id` | Logistics tracking for online orders, including carrier delays. |
| **`REORDER`** | Dependent | `reorder_id`| `UPC` | Tracks vendor resupply requests for low-stock items. |

---

## Getting Started

### Prerequisites
* **MySQL Server** (8.0+ recommended)
* **MySQL Workbench**, DBeaver, phpMyAdmin, or the MySQL CLI

### Installation & Execution

1. **Clone the repository:**
   ```bash
   git clone https://github.com/sunnywork124-ai/Electronic-Vendor-Database.git
   cd Electronic-Vendor-Database
*

2. **Initialize the database and sample data:**
   * Open your MySQL client and execute the `schema_and_data.sql` script.
   * This will automatically create the `electronics_vendor` database, construct all 12 tables with foreign key constraints, and insert the sample dataset (including specific edge cases like California out-of-stocks and lost shipments).

3. **Run the analytical queries:**
   * Open `test_queries.sql` in your MySQL editor and execute the queries individually to inspect the outputs.

---

## Analytical & Operational Queries

The `test_queries.sql` script provides solutions to the following client scenarios:

1. **Lost Shipment Resolution:** Simulates the recovery of a destroyed USPS package (Tracking `123456`) by locating the customer contact info, retrieving the shipment contents, and creating a duplicate replacement order via `INSERT`.
2. **Top Customer by Spend:** Identifies the customer with the highest total dollar-amount spent across all orders in the trailing 12 months.
3. **Top 2 Products by Revenue:** Ranks the top 2 grossing products by total dollar-amount sold over the past year.
4. **Top 2 Products by Volume:** Ranks the top 2 products by raw unit quantity sold in the past year.
5. **Regional Out-of-Stock Analysis:** Locates specific products that currently have a quantity of `0` at *every* retail store located in the state of California.
6. **SLA Delivery Breaches:** Identifies all shipments that were delivered late (actual delivery date surpassed the promised date) or are currently undelivered and past due.
7. **Monthly Contract Billing:** Generates an itemized monthly statement aggregating totals for all contract customers (those with an `account_no`) for the prior billing period.

---

## Credits & Acknowledgements

* **[dbdiagram.io](https://dbdiagram.io):** Used its web platform to build and visualize the logical Relational Model diagram.