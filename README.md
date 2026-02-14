# What This Project Demonstrates
This project models how an organisation manages infrastructure maintenance from issue reporting to task completion. It focuses on accountability, data integrity and operational monitoring rather than simple data storage.

The goal is to demonstrate practical readiness to work with real information systems where accuracy and traceability are essential.

# Infrastructure Maintenance Information System (IMS)

## Overview

The Infrastructure Maintenance Information System is a relational database project that models how an organisation manages infrastructure faults, assigns contractors, and monitors maintenance completion. The system emphasises accountability, controlled updates, and structured reporting similar to operational maintenance tracking environments.

---

## Workflow Representation

The database simulates a real operational process:

1. An official reports a fault for a specific building
2. The request is recorded and tracked
3. A work order is issued to a service provider
4. The provider performs the maintenance task
5. Status updates continue until completion
6. Management reviews performance and activity reports

---

## Entity Relationship Diagram (ERD)

The ERD illustrates table relationships, keys and workflow connections between system entities.

![ERD](ERD.png)

---

## Core Entities

* Officials – responsible personnel
* Buildings – managed infrastructure locations
* ServiceProviders – maintenance contractors
* MaintenanceRequests – reported issues
* WorkOrders – authorised maintenance tasks

Relationships ensure every request and work order can be traced to a responsible person and service provider.

---

## Technical Features

* Relational schema with keys and constraints
* Controlled data operations using stored procedures
* Views for simplified operational access
* Basic SQL queries for data retrieval
* Analytical queries for performance monitoring
* Structured reporting queries

---

## Repository Structure

```
InfrastructureMaintenanceIMS/
│
├── DatabaseSchema.sql        # Tables, keys and constraints
├── SampleData.sql            # Initial dataset
├── Procedures.sql            # Controlled insert/update logic
├── Views.sql                 # Operational data access layer
├── Basic_Queries.sql         # Fundamental SQL queries
├── Analytical_Queries.sql    # Decision-support analysis
├── Reports.sql               # Management reporting outputs
├── ERD.png                   # Entity Relationship Diagram
└── README.md                 # Project documentation
```

---

## Purpose

This project demonstrates practical database development and information management skills by modelling a structured maintenance workflow rather than a theoretical dataset. The focus is on data integrity, traceability and operational reporting.

---

## How to Use
1. Execute DatabaseSchema.sql
2. Insert data using SampleData.sql
3. Run Procedures.sql and Views.sql
4. Execute queries in Basic_Queries.sql and Analytical_Queries.sql
5. Generate reports from Reports.sql

## Author

Student Information Systems Portfolio Project
