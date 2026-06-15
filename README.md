🏥 NITW Dispensary Management System Database

A relational database designed to manage Patient Records, Dispensary Inventory, and Smart AI-driven Healthcare Logistics for the National Institute of Technology, Warangal.

Developed by:
Mrinaal Gupta

🗂️ Overview

This project involves building a structured and optimized Oracle SQL databasez to efficiently handle the daily clinical operations of a university campus dispensary. It acts as a comprehensive backend, moving beyond simple CRUD operations to incorporate database-driven "smart" logic for automated healthcare monitoring.

🛠️ Technologies Used

Database Engine: Oracle Database / Oracle Live SQL (Standard Relational DBMS)
SQL (DDL & DML): Used for creating structural relational schemas, data constraints, and inserting test records
PL/SQL: Used to build advanced procedural logic, including database Triggers, Stored Procedures, Functions, and dynamic Views
Mermaid.js: Used for generating clean, text-based Entity-Relationship (ER) architectural diagrams

⚙️ Core Functionalities (Standard Operations)

Patient Management: Registers and tracks demographics for students, faculty, and staff, including specific campus locations (like hostel blocks)
Doctor Directory: Manages available medical staff, their specializations, and contact information
Visit & Appointment Logging: Records patient consultations, specific symptoms, and links them to the attending doctor
Inventory Tracking: Monitors the stock levels of medicines, dosages, and expiry dates
Prescription Processing: Maps prescribed medicines to specific patient visits and ensures accurate medical history tracking

🧠 Smart Features (Advanced Logic)

Real-Time Epidemic Tracking: A database trigger automatically detects if 5 or more students from the same hostel block report identical symptoms within a 48-hour window, instantly generating an emergency alert
Predictive Inventory Management: A scheduled procedure calculates daily consumption rates of medicines and generates a proactive alert if stock is predicted to run out within the next 7 days
Smart Queue & Wait Time Calculation: A live view dynamically calculates a student's expected wait time based on their token number, consultation averages, and the live status of the queue ahead of them

📂 Project Files

📄 `RelationalTables.sql`: The database schema (DDL) containing all tables and constraints
💾 `SampleData.sql`: Dummy records (DML) to populate the tables and set up scenarios to test the triggers
⚡ `PL-SQL.sql`: The operational logic layer containing Triggers, Views, and Procedures for the smart features
🗺️ `ER_DIAGRAM.md`: A Mermaid.js representation of the Entity-Relationship flow

