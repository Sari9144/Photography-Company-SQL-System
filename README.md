# Photography Event Management Database

A SQL Server database project for managing a photography company that handles event bookings, customers and photographers.

The project demonstrates how business logic can be implemented directly inside the database using advanced SQL Server features.

---

## System Overview

This database models the workflow of a photography company that manages event bookings and assigns photographers to each event.

The system includes automated logic for pricing calculations, customer conditions and photographer salary updates.

---

## Core Features

### Event Management

The system stores and manages event information including:

* customer details
* photographer assignment
* event type
* event location and timing
* working hours

This allows the company to track all events and assignments efficiently.

---

### Dynamic Pricing Engine

Event pricing is calculated automatically based on several business rules.

| Pricing Factor      | Description                            |
| ------------------- | -------------------------------------- |
| Base Price          | Defined per event type                 |
| Seasonal Adjustment | Price changes depending on event month |
| Work Hours          | Additional charges for extended events |
| Customer Conditions | Special pricing adjustments            |

All calculations are implemented using SQL functions and executed through stored procedures.

---

### Photographer Salary Automation

Photographer salaries are calculated automatically based on performance.

The calculation considers:

* number of events handled
* total event revenue generated in the last month

This demonstrates aggregation and automation using SQL Server procedures.

---

### Data Validation Rules

The database includes triggers that enforce business rules during data insertion.

These rules ensure that invalid event scheduling cannot be stored in the system and maintain data integrity.

---

## Database Components

The project demonstrates the use of the following SQL Server objects:

| Component         | Purpose                           |
| ----------------- | --------------------------------- |
| Tables            | Store core system data            |
| Views             | Combine data from multiple tables |
| Functions         | Perform reusable calculations     |
| Stored Procedures | Execute business logic            |
| Triggers          | Enforce system rules              |

---

## Project Structure

```
photography-event-management-db
?
??? script.sql
??? function.sql
??? README.md
??? .gitignore
```

### script.sql

Creates the entire database structure including:

* tables
* relationships
* initial sample data

### function.sql

Contains the system's business logic:

* views used for calculations
* pricing functions
* stored procedures
* validation triggers

---

## Technologies

| Technology                 | Usage                           |
| -------------------------- | ------------------------------- |
| SQL Server                 | Database engine                 |
| T-SQL                      | Query and programming language  |
| Relational Database Design | Data modeling and relationships |

---

## Project Goal

The goal of this project is to demonstrate practical SQL Server development skills including database design, relational modeling and implementation of business logic directly inside the database layer.