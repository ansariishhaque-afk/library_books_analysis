README — Data Analytics Project
Overview

This project focuses on end-to-end data analytics using Python, SQL, and PostgreSQL. The workflow includes exploratory data analysis (EDA), data cleaning, designing database tables, importing datasets, and running SQL queries to extract insights.
The main objective is to analyze book sales, customer behavior, and order patterns using structured data stored in a PostgreSQL database.

Dataset

The project uses three related datasets:

Books
Contains book information including title, author, genre, published year, price, and stock levels.

Customers
Includes customer demographics such as name, email, phone number, city, and country.

Orders
Contains transactional order data such as quantity, total amount, and order date.

Database schema is defined in the uploaded SQL file:
library sql1.sql 
ools & Technologies

Python (for EDA, cleaning, visualization)

PostgreSQL (database server)

pgAdmin / SQL Shell (query execution)

SQL (data extraction and analytics)

Pandas / NumPy (data manipulation)

Matplotlib / Seaborn (visualization)

Project Steps
1. Data Import & Database Setup

Created tables: Books, Customers, and Orders.

Imported CSV files into PostgreSQL using the COPY command.

Established relationships using foreign keys:

Orders.Customer_ID → Customers.Customer_ID

Orders.Book_ID → Books.Book_ID

2. Data Cleaning

Steps included:

Handling missing values.

Standardizing text fields (e.g., genre, country names).

Verifying data formats for dates and numeric attributes.

Checking referential integrity between tables.

3. Exploratory Data Analysis (EDA)

Performed using Python:

Summary statistics for price, revenue, and quantity.

Genre distribution of books.

Time-based sales patterns.

Identifying high-value customers.

Stock vs. sales comparisons.

4. SQL Analysis

Key SQL queries included (based on the SQL file):

Retrieve all books in a specific genre.

Filter books published after a certain year.

Customer segmentation by country.

Monthly order filtering (e.g., November 2023).

Total stock count.

Identify most expensive or lowest-stock books.

Join queries to explore customer orders.

Total revenue calculation.

Books sold per genre.

Most frequently ordered book.

Authors with the highest sales.

Remaining stock after all orders.

Customer who spent the most.

(See full list in library sql1.sql.) 
5. Results & Insights

Some of the insights generated from the dataset include:

Popular Genres: Identification of high-demand genres based on orders.

Customer Demographics: Key countries and cities contributing to revenue.

Sales Performance:

Top-selling books

Most profitable customers

Revenue generated over time

Inventory Analysis:

Books with low stock

Calculated remaining stock after subtracting order quantities

Author Performance:

Authors generating the most sales

Genre-wise performance statistics

Project Structure
/project-folder
│
├── data/
│   ├── books.csv
│   ├── customers.csv
│   └── orders.csv
│
├── sql/
│   └── library sql1.sql
│
├── notebooks/
│   └── eda.ipynb
│
├── scripts/
│   └── data_cleaning.py
│
└── README.md
How to Run the Project
1. Setup PostgreSQL

Install PostgreSQL and pgAdmin.

Create a new database (e.g., BookStoreDB).

Run the SQL file to create tables:
\i 'path_to/library sql1.sql'
2. Load Data

Update file paths inside the SQL script if needed, then run the COPY statements.

3. Run Python Analysis

Install dependencies:
pip install pandas numpy matplotlib seaborn psycopg2
Conclusion

This project demonstrates a complete data analytics workflow—from raw data loading to SQL-based analysis. The insights derived help evaluate book inventory, customer spending behavior, sales trends, and revenue metrics.
