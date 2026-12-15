# 🗄️ DATA DIGGER – SQL PROJECT

<p align="center">

![MySQL](https://img.shields.io/badge/MySQL-Database-blue?style=for-the-badge&logo=mysql)
![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

**A Practical SQL Database Management Project Based on an E-Commerce Store**

</p>

---

## 📌 1. Project Overview

**Data Digger** is a practical SQL database management project developed using MySQL. It focuses on creating, managing and manipulating a relational database for an E-Commerce Store.

The project contains four interconnected tables to manage customer information, orders, products and order details.

It demonstrates practical implementation of SQL queries, CRUD operations, joins, subqueries and aggregate functions.

## 🎯 2. Project Objectives

- Understand SQL and relational database concepts.
- Create and manage databases and tables.
- Implement primary keys and foreign keys.
- Perform CRUD operations.
- Retrieve and filter records using SQL queries.
- Apply aggregate functions.
- Understand relationships between tables.
- Gain practical experience with MySQL Workbench.

## 🛠️ 3. Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management |
| SQL | Query Language |
| MySQL Workbench | SQL Development |
| GitHub | Project Hosting |

## 🗄️ 4. Database Information

**Database Name:** `data_digger`

The project consists of four relational tables:

| No. | Table Name | Description |
|---|---|---|
| 1 | Customers | Customer information |
| 2 | Orders | Customer order records |
| 3 | Products | Product details and stock |
| 4 | OrderDetails | Individual order information |

## 🔗 5. Database Relationships

The database uses primary keys and foreign keys to establish relationships.

- Customers → Orders
- Orders → OrderDetails
- Products → OrderDetails

### ER Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDERDETAILS : contains
    PRODUCTS ||--o{ ORDERDETAILS : included_in
```

## 📋 6. Table Structures

### 1. Customers

| Column | Data Type |
|---|---|
| customerid | INT (Primary Key) |
| name | VARCHAR(100) |
| email | VARCHAR(100) |
| address | VARCHAR(200) |

### 2. Orders

| Column | Data Type |
|---|---|
| orderid | INT (Primary Key) |
| customerid | INT (Foreign Key) |
| orderdate | DATE |
| totalamount | DECIMAL(10,2) |

### 3. Products

| Column | Data Type |
|---|---|
| productid | INT (Primary Key) |
| productname | VARCHAR(100) |
| price | DECIMAL(10,2) |
| stock | INT |

### 4. OrderDetails

| Column | Data Type |
|---|---|
| orderdetailid | INT (Primary Key) |
| orderid | INT (Foreign Key) |
| productid | INT (Foreign Key) |
| quantity | INT |
| subtotal | DECIMAL(10,2) |

## ⚙️ 7. Operations Implemented

### 👤 Customers Table
- Insert at least five customers.
- Retrieve all customer details.
- Update customer addresses.
- Delete customers using CustomerID.
- Search customers by name.

### 📦 Orders Table
- Insert at least five orders.
- Retrieve orders of a specific customer.
- Update order amounts.
- Delete orders using OrderID.
- Retrieve orders from the last 30 days.
- Calculate highest, lowest and average order amounts.

### 💻 Products Table
- Insert at least five products.
- Sort products by price in descending order.
- Update product prices.
- Delete out-of-stock products.
- Retrieve products within a price range.
- Find maximum and minimum product prices.

### 🧾 OrderDetails Table
- Insert at least five records.
- Retrieve details of a specific order.
- Calculate total revenue using SUM().
- Retrieve the top three most ordered products.
- Count product sales using COUNT().

## 🧠 8. SQL Concepts Used

| Concept | Description |
|---|---|
| CREATE | Create databases and tables |
| INSERT | Add records |
| SELECT | Retrieve records |
| UPDATE | Modify records |
| DELETE | Remove records |
| WHERE | Filter records |
| ORDER BY | Sort records |
| GROUP BY | Group records |
| INNER JOIN | Combine matching records |
| LEFT JOIN | Retrieve matching and unmatched records |
| SUBQUERIES | Nested SQL queries |
| PRIMARY KEY | Uniquely identify records |
| FOREIGN KEY | Establish relationships |

## 📊 9. Aggregate Functions

The project implements the following aggregate functions:

- `sum()` – Calculates total revenue.
- `avg()` – Calculates average order amount.
- `max()` – Finds the highest value.
- `min()` – Finds the lowest value.
- `count()` – Counts records.

## 🔄 10. CRUD Operations

CRUD represents the four basic database operations.

| Operation | SQL Command | Purpose |
|---|---|---|
| Create | INSERT | Add new records |
| Read | SELECT | Retrieve records |
| Update | UPDATE | Modify records |
| Delete | DELETE | Remove records |

## ▶️ 11. How to Run the Project

**Prerequisites:**
- MySQL Server
- MySQL Workbench

**Steps:**

1. Clone or download this repository.
2. Open MySQL Workbench.
3. Connect to your MySQL Server.
4. Open the `data_digger.sql` file.
5. Execute the database creation query.
6. Create all four tables.
7. Insert the sample records.
8. Execute the assignment queries.
9. Verify the output.

## 📁 12. Repository Structure

```text
data-digger-sql/
│
├── README.md
│
├── sql/
│   └── data_digger.sql
│
└── screenshots/
    ├── customers.png
    ├── orders.png
    ├── products.png
    └── orderdetails.png
```

## 🎓 13. Learning Outcomes

Through this project, I gained practical experience in:

- SQL query writing and execution.
- Relational database design.
- Database creation and management.
- CRUD operations.
- Primary and foreign keys.
- Joins and subqueries.
- Aggregate functions.
- Data filtering and sorting.
- Referential integrity.

## 🚀 14. Future Enhancements

Possible improvements include:

- Adding payment and shipping tables.
- Implementing stored procedures.
- Creating database views.
- Implementing triggers.
- Automating stock management.
- Connecting the database with Python.
- Developing an E-Commerce dashboard using Power BI.

## 🏁 15. Conclusion

**Data Digger** is a practical MySQL project that demonstrates the fundamentals of relational database management through an E-Commerce Store example.

It covers four interconnected tables and important SQL concepts, including CRUD operations, joins, subqueries and aggregate functions.

This project helped me strengthen my practical SQL knowledge and understand how databases are designed and managed in real-world applications.

---

## 👨‍💻 Output
<img width="358" height="144" alt="SELECT" src="https://github.com/user-attachments/assets/6809aa39-a4d0-461b-a6af-8c5056af9148" />
<img width="427" height="130" alt="Update" src="https://github.com/user-attachments/assets/484d5e00-e411-47b1-800d-95934d14d615" />
<img width="605" height="142" alt="SUM" src="https://github.com/user-attachments/assets/aa8fd112-4f89-4f3d-9101-f9977a378bf5" />
<img width="380" height="149" alt="Retrive" src="https://github.com/user-attachments/assets/e2920317-4cb1-45e6-b1ba-0e642b395864" />
<img width="501" height="162" alt="MIN   MAX" src="https://github.com/user-attachments/assets/b9fb9751-6484-4f5a-976a-95baea58db88" />
<img width="433" height="147" alt="Delete" src="https://github.com/user-attachments/assets/1ebb2cdb-def1-4d00-9856-aa18c947e3a4" />
<img width="374" height="121" alt="COUNT" src="https://github.com/user-attachments/assets/a1dc0751-e59b-477e-8ede-dfb81c16e8a3" />



---

<p align="center">
  ⭐ If you find this project useful, consider giving it a star!
</p>
