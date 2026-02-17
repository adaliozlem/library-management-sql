{\rtf1\ansi\ansicpg1252\cocoartf2868
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fmodern\fcharset0 Courier;\f1\fmodern\fcharset0 Courier-Oblique;}
{\colortbl;\red255\green255\blue255;\red195\green123\blue90;\red19\green20\blue21;\red174\green176\blue183;
\red185\green101\blue173;\red89\green158\blue96;\red31\green46\blue49;}
{\*\expandedcolortbl;;\csgenericrgb\c76471\c48235\c35294;\csgenericrgb\c7451\c7843\c8235;\csgenericrgb\c68235\c69020\c71765;
\csgenericrgb\c72549\c39608\c67843;\csgenericrgb\c34902\c61961\c37647;\csgenericrgb\c12157\c18039\c19216;}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx560\tx1120\tx1680\tx2240\tx2800\tx3360\tx3920\tx4480\tx5040\tx5600\tx6160\tx6720\pardirnatural\partightenfactor0

\f0\fs26 \cf2 \cb3 # \cf4 Library Management System - SQL Project\
\
A comprehensive SQL database project demonstrating library management operations including books, authors, members, and loan tracking.\
\
\cf2 ## \cf4 Project Overview\
\
This project showcases a relational database designed for managing a library system with:\
\cf2 - **\cf4 Authors\cf2 ** \cf4 - Author information and biographical data\
\cf2 - **\cf4 Books\cf2 ** \cf4 - Book inventory with ISBNs, genres, and pricing\
\cf2 - **\cf4 Members\cf2 ** \cf4 - Library membership records\
\cf2 - **\cf4 Loans\cf2 ** \cf4 - Book borrowing and return tracking\
\
\cf2 ## \cf4 Database Schema\
\
\cf2 ### \cf4 Tables\
\
\cf2 1. **\cf4 authors\cf2 ** \cf4 (8 records)\
   \cf2 - \cf4 author_id (Primary Key)\
   \cf2 - \cf4 first_name, last_name\
   \cf2 - \cf4 birth_year, nationality\
\
\cf2 2. **\cf4 books\cf2 ** \cf4 (10 records)\
   \cf2 - \cf4 book_id (Primary Key)\
   \cf2 - \cf4 title, isbn (Unique)\
   \cf2 - \cf4 author_id (Foreign Key \uc0\u8594  authors)\
   \cf2 - \cf4 publication_year, genre, price, stock_quantity\
\
\cf2 3. **\cf4 members\cf2 ** \cf4 (5 records)\
   \cf2 - \cf4 member_id (Primary Key)\
   \cf2 - \cf4 first_name, last_name, email (Unique)\
   \cf2 - \cf4 phone, membership_type, membership_date\
\
\cf2 4. **\cf4 loans\cf2 ** \cf4 (6 records)\
   \cf2 - \cf4 loan_id (Primary Key)\
   \cf2 - \cf4 book_id (Foreign Key \uc0\u8594  books)\
   \cf2 - \cf4 member_id (Foreign Key \uc0\u8594  members)\
   \cf2 - \cf4 loan_date, due_date, return_date, status\
\
\cf2 ## \cf4 Relationships\
\
\cf2 - \cf4 One author can write multiple books (1:N)\
\cf2 - \cf4 One member can borrow multiple books (1:N)\
\cf2 - \cf4 One book can be borrowed multiple times (1:N)\
\
\cf2 ## \cf4 Sample Queries\
\
\cf2 ### \cf4 Find All British Authors\
\cf2 ```
\f1\i \cf5 sql\

\f0\i0 \cf6 \cb7 SELECT * FROM authors WHERE nationality = 'British';\cb3 \
\cf2 ```\
\
### \cf4 Most Borrowed Books\
\cf2 ```
\f1\i \cf5 sql\

\f0\i0 \cf6 \cb7 SELECT b.title, COUNT(*) AS total_loans\
FROM loans l\
JOIN books b ON l.book_id = b.book_id\
GROUP BY b.title\
ORDER BY total_loans DESC;\cb3 \
\cf2 ```\
\
### \cf4 Overdue Books\
\cf2 ```
\f1\i \cf5 sql\

\f0\i0 \cf6 \cb7 SELECT\
    m.first_name || ' ' || m.last_name AS member,\
    b.title,\
    l.due_date,\
    CURRENT_DATE - l.due_date AS days_overdue\
FROM loans l\
JOIN members m ON l.member_id = m.member_id\
JOIN books b ON l.book_id = b.book_id\
WHERE l.return_date IS NULL\
  AND l.due_date < CURRENT_DATE;\cb3 \
\cf2 ```\
\
## \cf4 Technologies Used\
\
\cf2 - **\cf4 Database:\cf2 ** \cf4 PostgreSQL 14\
\cf2 - **\cf4 Tools:\cf2 ** \cf4 DataGrip\
\cf2 - **\cf4 SQL Features:\cf2 ** \cf4 JOINs, Aggregate Functions, Foreign Keys, Constraints\
\
\cf2 ## \cf4 Project Structure\
\cf2 ```\
\cf6 library-management-sql/\
\uc0\u9500 \u9472 \u9472  README.md                    # Project documentation\
\uc0\u9500 \u9472 \u9472  database/\
\uc0\u9474    \u9492 \u9472 \u9472  00_create_database.sql   # Create database\
\uc0\u9500 \u9472 \u9472  schema/\
\uc0\u9474    \u9492 \u9472 \u9472  01_create_tables.sql     # Create tables\
\uc0\u9500 \u9472 \u9472  data/\
\uc0\u9474    \u9492 \u9472 \u9472  02_insert_data.sql       # Insert sample data\
\uc0\u9492 \u9472 \u9472  queries/\
    \uc0\u9492 \u9472 \u9472  03_analysis_queries.sql  # Analysis queries\
\cf2 ```\
\
## \cf4 How to Use\
\
\cf2 1. \cf4 Create a PostgreSQL database\
\cf2 2. \cf4 Run \cf2 `\cf4 schema/01_create_tables.sql\cf2 ` \cf4 to create tables\
\cf2 3. \cf4 Run \cf2 `\cf4 data/02_insert_data.sql\cf2 ` \cf4 to populate data\
\cf2 4. \cf4 Explore with queries from \cf2 `\cf4 queries/03_analysis_queries.sql\cf2 `\
\
## \cf4 Skills Demonstrated\
\
\cf2 - \cf4 Database design and normalization\
\cf2 - \cf4 Foreign key relationships\
\cf2 - \cf4 JOIN operations (2-table and 3-table)\
\cf2 - \cf4 Aggregate functions (COUNT, SUM, AVG)\
\cf2 - \cf4 Date calculations\
\cf2 - \cf4 Subqueries and filtering\
\
\cf2 ## \cf4 Author\
\
\cf2 **\cf4 Ozlem Adali\cf2 **\
- \cf4 Data Analyst Level 4\
\cf2 - \cf4 Location: London, UK\
\
\cf2 ## \cf4 License\
\
This project is open source and available for educational purposes.\
}