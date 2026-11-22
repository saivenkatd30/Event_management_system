# Event Management System – MySQL

## Project Overview

The Event Management System is a database management project developed using MySQL. It is designed to manage events, participants, registrations, attendance, and certificates efficiently.

This project demonstrates the practical implementation of SQL concepts, relational database design, data manipulation, and retrieval operations.

## Objectives

- Manage event and participant information.
- Maintain event registration records.
- Track participant attendance.
- Manage participation and winner certificates.
- Retrieve information using SQL queries.
- Implement relationships between multiple database tables.

## Technologies Used

- **Database:** MySQL
- **Query Language:** SQL
- **Development Tool:** MySQL Workbench

## Database Structure

**Database Name:** `ems`

The project consists of five tables:

| Table | Description |
|---|---|
| Events | Stores event names, types, dates, venues, and registration fees. |
| Participants | Stores participant details such as name, email, phone, and city. |
| Registrations | Maintains event registration details and registration status. |
| Attendance | Tracks participant attendance for registered events. |
| Certificates | Maintains certificate details and issue dates. |

## SQL Concepts Implemented

**1. Database Operations**
- CREATE DATABASE
- CREATE TABLE
- INSERT
- SELECT
- UPDATE
- DELETE

**2. String Functions**
- UPPER()
- LOWER()
- LEFT()
- CONCAT()

**3. Date and Time Functions**
- MONTH()
- DAYNAME()
- DATEDIFF()
- DATE_FORMAT()
- CURRENT_DATE()
- NOW()

**4. Aggregate Functions**
- COUNT()
- AVG()
- MAX()

**5. Grouping and Filtering**
- GROUP BY
- HAVING
- ORDER BY
- WHERE

**6. Joins**
- INNER JOIN
- LEFT JOIN
- Multiple Table Joins

**7. Subqueries**
- Single-row Subqueries
- Nested Subqueries
- IN Operator
- Aggregate-based Subqueries

**8. Views**
- Participant Event Details
- Event Attendance Summary

**9. Transaction Control Language**
- START TRANSACTION
- SAVEPOINT
- ROLLBACK
- COMMIT

**10. Advanced SQL Concepts**
- Stored Procedures
- Triggers
- Archive Tables
- Attendance History

## Sample Queries and Operations

- Retrieve participants based on their city.
- Update registration fees for workshop events.
- Calculate the total number of participants registered for each event.
- Find average registration fees based on event type.
- Retrieve participant and event details using multiple joins.
- Identify participants with present attendance records.
- Generate event attendance summaries using views.
- Manage database transactions using savepoints and rollback.

## How to Execute

1. Install MySQL Server and MySQL Workbench.
2. Clone or download this repository.
3. Open MySQL Workbench.
4. Open the `ems_cg.sql` file.
5. Execute the SQL script.
6. Run the queries to view and manipulate the database records.

## Learning Outcomes

- Understanding relational database design.
- Working with primary keys and foreign keys.
- Performing CRUD operations.
- Writing SQL queries using built-in functions.
- Implementing joins and nested subqueries.
- Creating and managing database views.
- Understanding transaction management.
- Exploring stored procedures and triggers.

## Future Enhancements

- Develop a front-end interface for event management.
- Implement participant and administrator authentication.
- Integrate online event registration and payment functionality.
- Automate certificate generation.
- Introduce event analytics and reporting.

