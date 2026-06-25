# SQL Data Warehouse Analysis

## Overview

This project demonstrates the design and analysis of a SQL data warehouse using MySQL Workbench. The database follows a star schema with one fact table and three dimension tables.

## Database Schema

![ER Diagram](waste_EER.png)

## Tables

- facttrips
- dimdate
- dimstation
- dimtruck

## SQL Concepts Demonstrated

- SQL Joins
- GROUP BY
- Aggregate Functions
- Window Functions (RANK)
- Primary Keys
- Foreign Keys
- Star Schema Design
- Data Warehouse Modeling

## Sample Analysis

The project includes SQL queries to:

- Calculate total waste collected by city
- Find average waste by date
- Identify the maximum waste collected by each city
- Analyze truck-wise waste collection
- Perform date-based analytical reporting

## Technologies

- MySQL 8
- MySQL Workbench
- SQL
