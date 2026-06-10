# DBA381 – BookStore Database Project

## Overview

This project was developed as part of the **DBA381 Database Administration** course and demonstrates the design, implementation, security configuration, and administration of a relational database using **Oracle Database 21c Autonomous Database**.

The system models an online bookstore environment, allowing for the management of books, authors, customers, orders, and related business processes through a normalized relational database structure.

---

## Project Objectives

The purpose of this project was to:

* Design a fully normalized relational database.
* Implement database objects using Oracle SQL.
* Establish primary and foreign key relationships.
* Populate the database with realistic sample data.
* Configure database security using roles and privileges.
* Monitor database activities and user access.
* Demonstrate database administration concepts within Oracle Autonomous Database.

---

## Database Features

### Core Entities

The database includes entities such as:

* Authors
* Books
* Categories
* Customers
* Orders
* Order Details
* Publishers
* Payments

### Implemented Functionality

✔ Table creation and constraints

✔ Primary Keys

✔ Foreign Keys

✔ Referential Integrity

✔ Data Population Scripts

✔ Role-Based Security

✔ Privilege Management

✔ Monitoring and Auditing Scripts

✔ Oracle Autonomous Database Deployment

---

## Project Structure

```text
DBA381_Project/
│
├── DDL/
│   └── BookStore_final.ddl
│       ├── Table definitions
│       ├── Constraints
│       ├── Relationships
│       └── Database schema creation
│
├── SQL/
│   ├── Inserts.sql
│   │   └── Sample data population
│   │
│   └── Part4_Security_Monitoring.sql
│       ├── Role creation
│       ├── Privilege assignment
│       ├── Security configuration
│       └── Monitoring queries
│
├── Report document with Screenshots/
│   └── DBA381_PROJECTFinal.pdf
│       └── Complete project report
│
└── Wallet_BookstoreDB/
    ├── Oracle connection wallet files
    ├── Network configuration
    └── Database connectivity resources
```

---

## Database Design

The database was designed using Oracle data modelling principles and follows relational database best practices.

Design considerations include:

* Entity Relationship Modelling (ERD)
* Data Integrity Enforcement
* Normalization
* Referential Integrity
* Security and Access Control

For the complete design documentation, screenshots, and implementation details, refer to:

`Report document with Screenshots/DBA381_PROJECTFinal.pdf`

---

## Installation & Setup

### Prerequisites

* Oracle Database 21c or later
* Oracle SQL Developer
* Oracle SQL Developer Data Modeler
* Oracle Autonomous Database account (optional)

### Step 1: Create Database Objects

Execute:

```sql
@DDL/BookStore_final.ddl
```

This creates all tables, keys, and constraints.

### Step 2: Populate Sample Data

Execute:

```sql
@SQL/Inserts.sql
```

This loads the database with sample records.

### Step 3: Configure Security

Execute:

```sql
@SQL/Part4_Security_Monitoring.sql
```

This script:

* Creates roles
* Grants privileges
* Demonstrates security administration
* Enables monitoring functionality

---

## Security Implementation

The project demonstrates Oracle database security concepts including:

### Role-Based Access Control (RBAC)

* User roles
* Privilege assignment
* Principle of least privilege

### Monitoring and Administration

* User activity monitoring
* Access control validation
* Security auditing examples

---

## Technologies Used

| Technology                        | Purpose                |
| --------------------------------- | ---------------------- |
| Oracle Database 21c               | Database Platform      |
| Oracle Autonomous Database        | Cloud Database Hosting |
| Oracle SQL Developer              | Database Development   |
| Oracle SQL Developer Data Modeler | Database Design        |
| SQL                               | Database Programming   |

---

## Learning Outcomes

This project demonstrates practical knowledge of:

* Database Design
* Database Administration
* SQL Development
* Data Integrity Management
* Security Administration
* Oracle Autonomous Database Services
* Monitoring and Auditing

---

## Documentation

The full project report containing:

* Database Design
* Entity Relationships
* SQL Scripts
* Security Configuration
* Screenshots
* Implementation Evidence

can be found in:

```text
Report document with Screenshots/
└── DBA381_PROJECTFinal.pdf
```

---

## Important Security Notice

The Oracle Wallet included in this repository is intended for educational purposes only.

Before publishing this project publicly:

* Remove wallet files
* Remove credentials
* Regenerate connection configurations
* Review all security-sensitive information

Never commit production credentials or active database connection files to a public repository.

---

## Built by a collaborative student development team.
```
Laura-lee Jaynarain
Declin Vorkel
Tebatso letsoalo
Denzel Takunda Muranganwa
```
##Status
Currently deployed internally as a demo. Active development ongoing.

## Security Notice

Oracle Wallet files and database credentials have been intentionally excluded from this repository.

Users wishing to run the project should generate their own Oracle Autonomous Database wallet and update connection settings accordingly.

DBA381 – Database Administration Project

Oracle Database 21c | Oracle Autonomous Database

