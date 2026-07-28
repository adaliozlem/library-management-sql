# Library Management System - SQL Project

A PostgreSQL database project demonstrating relational design and analysis queries for a library system — books, authors, members, and loan tracking.

## Project Overview

This project showcases a relational database designed for managing a library system with:
- **Authors** - Author information and biographical data
- **Books** - Book inventory with ISBNs, genres, and pricing
- **Members** - Library membership records
- **Loans** - Book borrowing and return tracking

## Database Schema

### Tables

1. **authors** (8 records)
   - author_id (Primary Key)
   - first_name, last_name
   - birth_year, nationality

2. **books** (10 records)
   - book_id (Primary Key)
   - title, isbn (Unique)
   - author_id (Foreign Key → authors)
   - publication_year, genre, price, stock_quantity

3. **members** (5 records)
   - member_id (Primary Key)
   - first_name, last_name, email (Unique)
   - phone, membership_type, membership_date

4. **loans** (6 records)
   - loan_id (Primary Key)
   - book_id (Foreign Key → books)
   - member_id (Foreign Key → members)
   - loan_date, due_date, return_date, status

## Relationships

- One author can write multiple books (1:N)
- One member can borrow multiple books (1:N)
- One book can be borrowed multiple times (1:N)

## Sample Queries

### Find All British Authors
```sql
SELECT * FROM authors WHERE nationality = 'British';
```

### Most Borrowed Books
```sql
SELECT b.title, COUNT(*) AS total_loans
FROM loans l
JOIN books b ON l.book_id = b.book_id
GROUP BY b.title
ORDER BY total_loans DESC;
```

### Overdue Books
```sql
SELECT
    m.first_name || ' ' || m.last_name AS member,
    b.title,
    l.due_date,
    CURRENT_DATE - l.due_date AS days_overdue
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
  AND l.due_date < CURRENT_DATE;
```

## Technologies Used

- **Database:** PostgreSQL 14
- **Tools:** DataGrip
- **SQL Features:** JOINs, Aggregate Functions, Foreign Keys, Constraints

## Project Structure
```
library-management-sql/
├── README.md                    # Project documentation
├── database/
│   └── 00_create_database.sql   # Create database
├── schema/
│   └── 01_create_tables.sql     # Create tables
├── data/
│   └── 02_insert_data.sql       # Insert sample data
└── queries/
    └── 03_analysis_queries.sql  # Analysis queries
```

## How to Use

1. Create a PostgreSQL database
2. Run `schema/01_create_tables.sql` to create tables
3. Run `data/02_insert_data.sql` to populate data
4. Explore with queries from `queries/03_analysis_queries.sql`

## Skills Demonstrated

- Database design and normalization
- Foreign key relationships
- JOIN operations (2-table and 3-table)
- Aggregate functions (COUNT, SUM, AVG)
- Date calculations
- Subqueries and filtering

## Author

**Ozlem Adali (Yuzlem Adala)**
- NCFE Level 4 Diploma: Data Analyst
- Location: London, UK

## License

This project is open source and available for educational purposes.
