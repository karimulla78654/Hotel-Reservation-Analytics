# 🏨 Hotel Reservation Analytics

## 📌 Project Overview

**Hotel Reservation Analytics** is a MySQL-based data analytics project designed to analyze hotel reservation, guest, room, staff, and stay-related data.

The project uses SQL queries to transform raw hotel reservation data into meaningful business insights. The analysis focuses on booking demand, guest behavior, stay performance, staff and room performance, and booking-related problems.

---

## 🎯 Project Objectives

The main objectives of this project are:

* Analyze hotel booking demand and reservation patterns.
* Understand guest booking behavior.
* Evaluate stay performance.
* Analyze staff and room performance.
* Identify booking and stay-related problems.
* Generate meaningful business insights using SQL.
* Provide recommendations to improve hotel operations and customer experience.

---

## 🛠️ Tools & Technologies

* **MySQL**
* **SQL**
* **MySQL Workbench**
* **CSV Datasets**
* **Microsoft Excel** *(for supporting data analysis where applicable)*
* **Microsoft PowerPoint** *(for project presentation)*

---

## 🗂️ Project Structure

```text
hotel-reservation-analytics/
│
├── README.md
├── .gitignore
│
├── SQL/
│   ├── sqlminds_hra_import_tables.sql
│   └── sprint_1.sql
│
├── Datasets/
│   ├── bookings.csv
│   ├── guests.csv
│   ├── hotels.csv
│   ├── rooms.csv
│   ├── staff.csv
│   └── stays.csv
│
├── Documentation/
│   └── Hotel_Reservation_Analytics_documentation.docx
│
└── Presentation/
    └── Hotel_Reservation_Analytics_PPT.pptx
```

---

## 📊 Dataset Description

The project contains multiple datasets representing different parts of a hotel reservation system.

| Dataset        | Description                            |
| -------------- | -------------------------------------- |
| `hotels.csv`   | Contains hotel-related information     |
| `guests.csv`   | Contains guest/customer information    |
| `rooms.csv`    | Contains room-related information      |
| `bookings.csv` | Contains hotel reservation information |
| `stays.csv`    | Contains information about guest stays |
| `staff.csv`    | Contains hotel staff information       |

These datasets are connected through primary and foreign key relationships.

---

## 🗄️ Database Design

The project database contains the following major tables:

* **Hotels**
* **Guests**
* **Rooms**
* **Bookings**
* **Stays**
* **Staff**

### Key Relationships

```text
Guests
   │
   └── Bookings
          │
          ├── Hotels
          │
          └── Stays
                 │
                 ├── Rooms
                 │
                 └── Staff
```

The relationships between these tables allow reservation and operational data to be analyzed together.

---

## 🔍 Business Analysis

The analysis is divided into multiple business objectives.

### 1. Understand Booking Demand

The analysis examines:

* Booking volume across hotels.
* Booking channels.
* Room types requested.
* Changes in booking volume over time.
* Booking amounts across different groups.

### 2. Understand Guest Booking Behaviour

The analysis examines:

* Guests with multiple bookings.
* Guests with higher total booking amounts.
* Guest activity across different hotels.
* Guest reservation patterns.

### 3. Evaluate Stay Performance

The analysis examines:

* Stay duration.
* Stay-related performance.
* Booking and stay patterns.
* Operational performance.

### 4. Understand Staff and Room Performance

The analysis examines:

* Staff involvement in stays.
* Room utilization.
* Room-related performance.
* Staff and room activity.

### 5. Identify Booking and Stay Problems

The analysis helps identify:

* Booking issues.
* Stay-related issues.
* Unusual booking patterns.
* Operational problems that may require attention.

---

## 💻 SQL Analysis

SQL is used throughout the project for:

* Data retrieval
* Data filtering
* Sorting
* Aggregation
* Grouping
* Conditional analysis
* Joins
* Subqueries
* Business-level analysis

Example SQL concepts used include:

```sql
SELECT
    hotel_id,
    COUNT(*) AS total_bookings
FROM bookings
GROUP BY hotel_id;
```

The SQL analysis converts raw reservation data into useful information for decision-making.

---

## 📈 Key Insights

The project helps identify important patterns such as:

* Which hotels receive more bookings.
* Which booking channels are more frequently used.
* Which room types are requested more often.
* Which guests contribute higher booking value.
* How guest activity differs between hotels.
* How rooms and staff contribute to hotel operations.
* Where booking and stay-related problems may occur.

---

## 💡 Business Recommendations

Based on the analysis, hotels can:

* Focus marketing efforts on high-performing booking channels.
* Improve availability of highly requested room types.
* Develop loyalty strategies for frequent guests.
* Monitor high-value guests and provide better customer experiences.
* Improve room utilization.
* Optimize staff allocation based on operational demand.
* Monitor unusual booking and stay patterns.
* Use reservation data to improve operational planning.

---

## 🚀 How to Run the Project

### Step 1 — Install MySQL

Install **MySQL Server** and **MySQL Workbench**.

### Step 2 — Create the Database

Create a database in MySQL:

```sql
CREATE DATABASE hotel_reservation_analytics;
```

Then select it:

```sql
USE hotel_reservation_analytics;
```

### Step 3 — Create the Tables

Open the SQL file available in the `SQL` folder:

```text
sqlminds_hra_import_tables.sql
```

Run the required table creation statements.

### Step 4 — Import the Datasets

Import the CSV files from the `Datasets` folder into their corresponding MySQL tables.

### Step 5 — Run the Analysis

Open:

```text
SQL/sprint_1.sql
```

Run the SQL queries to perform the analysis.

---

## 📁 Project Files

### SQL

Contains SQL scripts used to create and analyze the database.

### Datasets

Contains the raw CSV datasets used in the project.

### Documentation

Contains the detailed project documentation.

### Presentation

Contains the final project presentation.

---

## 🎓 Project Type

**Data Analytics / SQL / MySQL Project**

### Domain

**Hotel & Hospitality Analytics**

---

## 👨‍💻 Author

**Pandi Naveen**

B.Tech – Computer Science and Engineering

Skills: SQL | MySQL | Python | Excel | Power BI | Data Analytics

---

## ⭐ Project Highlights

* Relational database design
* Multiple connected datasets
* Data import and validation
* SQL-based business analysis
* Aggregation and filtering
* Relational joins
* Business insights
* Hotel reservation analytics
* Data-driven recommendations

---

## 📌 Conclusion

The Hotel Reservation Analytics project demonstrates how SQL and relational database concepts can be applied to real-world hotel reservation data.

By analyzing bookings, guests, hotels, rooms, stays, and staff, the project provides actionable insights that can support better operational planning, guest experience, room management, and business decision-making.

---

⭐ **If you find this project useful, consider giving the repository a star!**
