# 🎬 Movies SQL Queries Using JOINs

## 📌 Project Overview

This project contains a collection of **SQL queries for analyzing movie data** using MySQL.

The main focus of this project is to practice and demonstrate **SQL JOIN operations**, along with filtering, sorting, grouping, and aggregate functions.

The project creates separate tables for **actors, languages, and movie details**, and connects them using primary and foreign-key-style relationships.

## 🗂️ Database Structure

The project uses the following tables:

### 1. `Act_mast`

Stores unique actor information.

* `Act_id` – Unique actor ID
* `Act_name` – Actor name

### 2. `Lang_mast`

Stores unique language information.

* `Lang_id` – Unique language ID
* `Lang_name` – Movie language

### 3. `Mov_det`

Stores movie details and connects movies with actors and languages.

* `Rel_year` – Movie release year
* `mov_name` – Movie name
* `Lang_id` – Language ID
* `Act_id` – Actor ID

## 🔗 SQL Concepts Used

This project demonstrates:

* `INNER JOIN`
* `SELECT`
* `WHERE`
* `LIKE`
* `BETWEEN`
* `DISTINCT`
* `ORDER BY`
* `LIMIT`
* `COUNT()`
* `GROUP BY`
* `HAVING`
* `ASC` / `DESC`
* Multiple-table JOINs
* Aggregate functions
* Filtering grouped data

## 🔍 Queries Included

Some of the questions answered in this project include:

1. Display all movie details.
2. Display movie names and actor names.
3. Find movies released in 2020.
4. Retrieve movies acted by a specific actor.
5. Find movies in Tamil language.
6. Display distinct movie languages.
7. Display unique actor names.
8. Find movies whose names start with `K`.
9. Find movies released between 2010 and 2020.
10. Sort movies by release year.
11. Sort movies alphabetically by movie name.
12. Find the latest 10 movies.
13. Find the earliest 10 movies.
14. Find actors whose names contain `"Khan"`.
15. Count the total number of movies.
16. Count movies by language.
17. Count movies by actor.
18. Count movies released each year.
19. Find the year with the highest number of releases.
20. Find the actor with the most movies.
21. Find languages with more than 100 movies.
22. Find actors who worked in multiple movies.
23. Find years with more than 50 movie releases.
24. Find actors who worked in more than 3 languages.

## 🛠️ Technologies Used

* **MySQL**
* **SQL**
* **JOIN Operations**
* **Aggregate Functions**

## 📁 Project Files

```text
Movies-Queries/
│
├── Movies_Queries(ans using join).sql
└── README.md
```

## 🎯 Learning Objective

The main objective of this project is to strengthen SQL skills by working with a movie dataset and applying different SQL concepts to extract meaningful information.

This project helped me practice **database table creation, data insertion, JOIN operations, filtering, sorting, grouping, and aggregation**.

## 🚀 Key Takeaways

Through this project, I learned how to:

* Connect multiple tables using `INNER JOIN`
* Retrieve related information from different tables
* Filter records using `WHERE`
* Group data using `GROUP BY`
* Filter grouped results using `HAVING`
* Perform calculations using aggregate functions
* Sort and limit query results
* Design a simple relational database structure

