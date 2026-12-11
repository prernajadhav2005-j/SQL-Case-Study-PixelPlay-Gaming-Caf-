# SQL-Case-Study-PixelPlay-Gaming-Cafe
🎮 PixelPlay Gaming Café — SQL Case Study
A MySQL database case study for managing the day-to-day operations of PixelPlay Gaming Café. The project converts the café's notebook-based records into a relational database and uses SQL queries to answer practical business questions.

📌 Project Overview
PixelPlay is a gaming café where customers book gaming stations, purchase snacks, and choose membership plans. This case study builds a database to store and manage these activities.

The project includes:
- Database and table creation
- Sample data insertion
- Primary key, foreign key, NOT NULL, and UNIQUE constraints
- Data insertion, updating, and deletion
- SQL joins and subqueries
- Aggregate functions and grouped reports
- Business-focused queries based on the case-study questions

🗄️ Database Design
Database name: Gaming_Cafe_DB
DBMS: MySQL
Number of tables: 7
Table	Purpose
customers	Stores customer details such as name, email, phone number, and signup date
memberships	Stores customer membership tiers and monthly fees
stations	Stores gaming station names, console types, and hourly rates
games	Stores game titles, genres, and age ratings
bookings	Stores customer station bookings, start times, and durations
snacks	Stores snack names and prices
orders	Stores customer snack orders, quantities, and order dates


Relationships
- A customer can have a membership record.
- A customer can make multiple bookings.
- A station can be associated with multiple bookings.
- A customer can place multiple snack orders.
- A snack can appear in multiple orders.
- bookings references customers and stations.
- orders references customers and snacks.

🧰 SQL Concepts Practiced
- DDL: CREATE DATABASE, CREATE TABLE, ALTER TABLE
- DML: INSERT, UPDATE, DELETE
- Constraints: PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE
- Joins: INNER JOIN, LEFT JOIN, RIGHT JOIN
- Subqueries
- Aggregate functions: COUNT(), SUM(), AVG()
- Grouping and filtering: GROUP BY, HAVING, WHERE
- Window functions: OVER(), PARTITION BY
- Other functions: CONCAT(), DATE()
- NULL handling and record checks

📂 Project Files
File	Description
Gaming_Cafe Casestudy_Prerna.sql	SQL script containing database setup, table creation, sample data, and query solutions
Gaming Cafe Case Study.md	Original business scenario, table requirements, sample data, and 20 case-study questions
README.md	Project overview and instructions


⚙️ How to Run the Project
1. Install and open MySQL Server and a MySQL client such as MySQL Workbench.
2. Download or clone this repository.
3. Open Gaming_Cafe Casestudy_Prerna.sql in your SQL editor.
4. Execute the script in order, from top to bottom.
5. Refresh the Schemas panel and select Gaming_Cafe_DB.
6. Run SELECT statements to view the created tables and query results.
The script creates the database, creates the seven tables, inserts sample records, and contains SQL statements for the case-study tasks.

📊 Business Questions Covered
The case study contains 20 questions, including:
1. Creating tables with required constraints.
2. Preventing duplicate customer email addresses.
3. Adding customers and gaming stations.
4. Updating customer contact details.
5. Handling a snack that is referenced by an existing order.
6. Updating PS5 station hourly rates.
7. Listing customers with their membership tiers.
8. Finding bookings longer than 60 minutes.
9. Listing Gold members and their fees.
10. Displaying snack order details.
11. Calculating customer booking expenditure.
12. Finding stations that have never been booked.
13. Listing all customers, including those who have not ordered snacks.
14. Generating readable booking descriptions.
15. Identifying customers with multiple snack orders.
16. Reporting each customer's membership tier and booking count.
The SQL file also includes related query variations and practice with window functions.

💡 Example Business Insight
The booking expenditure can be calculated using:
SELECT
    c.full_name,
    SUM(s.hourly_rate * b.duration_minutes / 60) AS total_booking_amount
FROM customers c
INNER JOIN bookings b
    ON c.customer_id = b.customer_id
INNER JOIN stations s
    ON b.station_id = s.station_id
GROUP BY c.customer_id, c.full_name;
This report calculates the total station-booking amount for each customer who has made at least one booking.

🎯 Learning Outcomes
Through this case study, I practiced designing a relational database, connecting tables through keys, manipulating records, and writing SQL queries to retrieve useful business information. It also helped me understand how database queries can support everyday business operations and reporting.

👩‍💻 Author
Prerna Jadhav
Final-Year Computer Engineering Student
