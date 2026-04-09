# PlatinumRx Data Analyst Assignment

## Project Overview

This assignment demonstrates my understanding of SQL, Spreadsheet analysis, and Python programming.  
The project is divided into three main phases:

1. SQL Proficiency  
2. Spreadsheet Proficiency  
3. Python Proficiency  

All the work was completed using MySQL Workbench for SQL, Microsoft Excel for spreadsheet tasks, and Python in VS Code.

---

# Phase 1: SQL Proficiency

In this phase, I created two database systems:

1. Hotel Management System  
2. Clinic Management System  

All SQL scripts are stored inside the **SQL/** folder.

---

## Hotel Management System

For the hotel system, I created the following tables:

- users  
- bookings  
- booking_commercials  
- items  

These tables were created in the file:

01_Hotel_Schema_Setup.sql  

After creating the tables, I inserted sample data so that queries could be tested properly.

---

## Hotel Queries Implemented

All hotel-related queries are written in:

02_Hotel_Queries.sql  

Below is the summary of the queries implemented:

**Query 1 — Last Booked Room**  
Retrieved the last booked room number for each user using MAX(booking_date) and joining the bookings table.

**Query 2 — November Billing**  
Calculated the total billing amount for each booking created in November 2021 by multiplying item_quantity with item_rate and grouping by booking_id.

**Query 3 — October Bills Above 1000**  
Fetched bill IDs and their total bill amounts for October 2021 where the total exceeded 1000 using GROUP BY and HAVING.

**Query 4 — Most and Least Ordered Items**  
Found the most and least ordered item for each month using GROUP BY and RANK() window function.

**Query 5 — Second Highest Bill per Month**  
Used DENSE_RANK() to identify the second highest bill value in each month.

---

## Clinic Management System

For the clinic system, I created the following tables:

- clinics  
- customer  
- clinic_sales  
- expenses  

These tables were created in:

03_Clinic_Schema_Setup.sql  

Sample data was inserted to test queries.

---

## Clinic Queries Implemented

All clinic queries are written in:

04_Clinic_Queries.sql  

**Query 1 — Revenue per Sales Channel**  
Calculated total revenue for each sales channel using SUM(amount) and GROUP BY.

**Query 2 — Top 10 Customers**  
Retrieved the top 10 most valuable customers based on total spending using ORDER BY and LIMIT.

**Query 3 — Monthly Profit Calculation**  
Calculated monthly revenue, expenses, and profit using Common Table Expressions (CTE).  
Profit was calculated as:

Profit = Revenue − Expense

**Query 4 — Most Profitable Clinic per City**  
Used RANK() function to find the clinic with the highest revenue in each city.

**Query 5 — Second Least Profitable Clinic per State**  
Used DENSE_RANK() to identify the second least profitable clinic per state.

---

# Phase 2: Spreadsheet Proficiency

In this phase, I created an Excel workbook named:

Spreadsheets/Ticket_Analysis.xlsx  

Two sheets were created:

1. ticket  
2. feedbacks  

---

## Step 1 — Data Preparation

In the ticket sheet, the following columns were created:

- ticket_id  
- created_at  
- closed_at  
- outlet_id  
- cms_id  

In the feedbacks sheet:

- cms_id  
- feedback_at  
- feedback_rating  
- ticket_created_at  

Sample data was entered based on the assignment.

---

## Step 2 — Populate ticket_created_at

The goal was to fetch the created_at value from the ticket sheet into the feedbacks sheet using cms_id.

I used INDEX and MATCH to perform the lookup.

Formula used:

=INDEX(ticket!B:B,MATCH(A2,ticket!E:E,0))

This matches cms_id from feedbacks with cms_id in ticket and returns the created_at value.

---

## Step 3 — Time Analysis

Two helper columns were created in the ticket sheet.

**Same_Day Column**

Formula used:

=INT(B2)=INT(C2)

This checks whether the created_at and closed_at values belong to the same day.

---

**Same_Hour Column**

Formula used:

=HOUR(B2)=HOUR(C2)

This checks whether both timestamps fall within the same hour.

---

## Outlet-wise Count

To count tickets per outlet, I used COUNTIFS.

**Same Day Count**

=COUNTIFS(D:D,I2,F:F,TRUE)

**Same Hour Count**

=COUNTIFS(D:D,I2,G:G,TRUE)

This calculated how many tickets were created and closed on the same day and same hour for each outlet.

---

# Phase 3: Python Proficiency

All Python scripts are stored inside the **Python/** folder.

---

## Script 1 — Time Converter

File:

01_Time_Converter.py  

This script converts minutes into hours and minutes.

Example:

Input: 130  
Output: 2 hrs 10 minutes  

Logic used:

- Divide minutes by 60 to get hours  
- Use modulus (%) to get remaining minutes  

---

## Script 2 — Remove Duplicate Characters

File:

02_Remove_Duplicates.py  

This script removes duplicate characters from a string using a loop.

Example:

Input: banana  
Output: ban  

Logic used:

- Loop through each character  
- Add only characters that are not already present  
- Skip duplicates  

---

# Tools Used

- MySQL Workbench  
- Microsoft Excel  
- Python 3  
- Visual Studio Code  
- GitHub  

---

# Project Structure

Data_Analyst_Assignment/

SQL/
- 01_Hotel_Schema_Setup.sql  
- 02_Hotel_Queries.sql  
- 03_Clinic_Schema_Setup.sql  
- 04_Clinic_Queries.sql  

Spreadsheets/
- Ticket_Analysis.xlsx  

Python/
- 01_Time_Converter.py  
- 02_Remove_Duplicates.py  

README.md  

