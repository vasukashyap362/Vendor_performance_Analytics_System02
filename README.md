# Vendor Performance Analytics System

## Overview

The Vendor Performance Analytics System (VPAS) is a centralized web-based procurement analytics platform developed to automate vendor evaluation and improve decision-making in supply chain management.

The system replaces traditional spreadsheet-based vendor tracking with a secure, scalable, and data-driven solution that calculates vendor performance automatically using predefined KPIs and displays real-time analytical dashboards.

This project was developed as an MCA academic project using Java Enterprise technologies with MVC architecture.

# Features

## Core Functionalities

* Secure Admin Authentication
* Vendor Data Management (CRUD Operations)
* Automated Vendor Performance Scoring
* Dynamic Vendor Categorization
* Real-Time Dashboard Analytics
* Search and Filtering Functionality
* Responsive User Interface
* Chart-Based Data Visualization
* Session Management and Security

# Problem Statement

Traditional vendor management systems heavily rely on spreadsheets and manual calculations, which introduce several issues:

* Human errors during calculations
* Lack of real-time monitoring
* No graphical analytics for quick decisions
* Vendor selection bias
* Poor procurement transparency
* Time-consuming reporting process

The Vendor Performance Analytics System solves these problems through automation, real-time visualization, and objective vendor evaluation.


# Objectives

* Automate vendor performance evaluation
* Digitize procurement workflows
* Reduce manual spreadsheet dependency
* Improve transparency in procurement operations
* Enable real-time monitoring and analytics
* Categorize vendors into Good, Average, and Poor tiers
* Provide data-driven procurement decisions


# Technology Stack

## Frontend

* HTML5
* CSS3
* Bootstrap 5
* JavaScript
* Chart.js
* JSP

## Backend

* Java 11
* Jakarta EE
* Java Servlets
* JDBC
* Gson Library

## Database

* MySQL 8.0

## Server

* Apache Tomcat

## Development Approach

* MVC Architecture
* Prototyping Model
* Agile Development Concepts


# System Architecture

The project follows a strict MVC (Model-View-Controller) architecture.

## Model Layer

Responsible for:

* Database interaction
* Data persistence
* CRUD operations
* Vendor data storage

Technology Used:

* MySQL
* JDBC
* DAO Layer

## View Layer

Responsible for:

* User Interface
* Dashboard rendering
* Charts and analytics visualization
* Forms and tables

Technology Used:

* JSP
* Bootstrap 5
* Chart.js
* HTML/CSS/JavaScript

## Controller Layer

Responsible for:

* Request handling
* Business logic processing
* Authentication management
* JSON response generation

Technology Used:

* Java Servlets
* Gson

# Key Modules

## 1. Authentication Module

Features:

* Secure Login System
* Session-Based Authentication
* Unauthorized Access Prevention

## 2. Vendor Management Module

Features:

* Add Vendor
* Update Vendor
* Delete Vendor
* View Vendor Details

Vendor Fields:

* Vendor Name
* Rating
* Quality Score
* Delivery Time
* Return Rate
* Performance Score
* Status

## 3. Performance Scoring Engine

The system automatically calculates vendor performance using a mathematical formula.

### Formula

```math
(Rating × 20) + (QualityScore × 0.3) - (DeliveryTime × 0.5) - (ReturnRate × 10)
```

### Vendor Categories

| Score Range | Status  |
| ----------- | ------- |
| >= 80       | Good    |
| 60 - 79     | Average |
| < 60        | Poor    |

## 4. Dashboard Analytics Module

Dashboard Features:

* Total Vendors
* Top Performance Score
* Average Score
* Lowest Score
* Pie Charts
* Bar Charts
* Dynamic Filtering
* Real-Time Search


# Database Design

## Main Entities

### Admin Entity

| Attribute     | Description        |
| ------------- | ------------------ |
| admin_id      | Primary Key        |
| username      | Login Username     |
| password_hash | Encrypted Password |
| email         | Contact Email      |

### Vendor Entity

| Attribute         | Description                         |
| ----------------- | ----------------------------------- |
| id                | Primary Key                         |
| name              | Vendor Name                         |
| rating            | User Rating                         |
| quality_score     | Product Quality Score               |
| delivery_time     | Average Delivery Time               |
| return_rate       | Defective Product Return Percentage |
| performance_score | Auto Calculated Score               |
| status            | Good/Average/Poor                   |
| created_at        | Timestamp                           |


# Data Integrity & Constraints

The system ensures data consistency and reliability using database constraints.

## Constraints Used

* Primary Key Constraints
* Foreign Key Constraints
* NOT NULL Constraints
* UNIQUE Constraints
* CHECK Constraints
* Default Constraints

## Example Validations

```sql
CHECK (rating >= 0.0 AND rating <= 5.0)
```

```sql
CHECK (return_rate >= 0.0)
```

These validations prevent invalid data from corrupting the scoring engine.


# Security Features

## Authentication & Session Management

* Secure session-based authentication
* Restricted dashboard access
* Automatic redirection for unauthorized users

## SQL Injection Prevention

* PreparedStatement used throughout backend
* No dynamic SQL query concatenation

## Input Validation

* HTML5 Validation
* Backend Exception Handling
* Type Validation

## XSS Protection

* Output encoding implemented
* User input sanitization



# Testing

The project underwent multiple levels of testing.

## Unit Testing

* Performance scoring algorithm testing
* DAO layer validation
* Boundary value testing

## Integration Testing

* JSP and Servlet communication
* JSON API validation
* Database connectivity testing

## System Testing

* End-to-end workflow validation
* Authentication testing
* Dashboard functionality testing

## User Acceptance Testing (UAT)

* Mock procurement workflow testing
* Dashboard usability evaluation


# Performance Highlights

* Dashboard loads within 2-3 seconds
* Real-time chart rendering
* Responsive UI across devices
* Efficient JDBC database operations
* Optimized JSON data transfer


# Project Timeline

| Phase                | Duration  |
| -------------------- | --------- |
| Requirement Analysis | 1-2 Weeks |
| System Design        | 2 Weeks   |
| Database Design      | 1 Week    |
| Frontend Development | 2-3 Weeks |
| Backend Development  | 3-4 Weeks |
| Integration          | 1 Week    |
| Testing              | 1-2 Weeks |
| Deployment           | 1 Week    |

Total Estimated Duration: 10-12 Weeks


# Feasibility Analysis

## Technical Feasibility

Built using stable and open-source technologies.

## Operational Feasibility

Simplifies procurement workflows and reduces manual effort.

## Economic Feasibility

No licensing costs due to open-source stack.

## Legal Feasibility

Maintains secure procurement audit trails and data privacy.

## Social Feasibility

Promotes transparency and fair vendor evaluation.


# Future Enhancements

Planned future improvements include:

* Machine Learning Based Prediction
* Predictive Vendor Delay Analysis
* Email & SMS Notification System
* ERP Integration
* Role-Based Access Control (RBAC)
* REST API Development
* Cloud Deployment
* Advanced Analytics Dashboard


# Advantages of the System

* Eliminates manual calculations
* Improves procurement transparency
* Enables objective vendor evaluation
* Reduces human bias
* Enhances decision-making speed
* Provides real-time analytics
* Improves operational efficiency
* Cost-effective implementation


# Conclusion

The Vendor Performance Analytics System successfully transforms traditional vendor evaluation into an automated, intelligent, and analytics-driven process.

By integrating secure authentication, automated mathematical scoring, real-time dashboards, and scalable MVC architecture, the project delivers a robust procurement analytics solution.

The system enhances transparency, operational efficiency, vendor accountability, and supply chain decision-making while utilizing a fully open-source technology stack.



# Author

## Prince Maurya  ## Vasu Kashyap

Master of Computer Applications (MCA)
Uttaranchal University

---

# License

This project is developed for academic and educational purposes.
