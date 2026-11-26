
<h1 align="center">🎵 Music Store Data Analysis using SQL</h1>

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/MySQL%20Workbench-00758F?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge" />
</p>

<p align="center">
  Analyzing an online music store's data to uncover insights about customers, sales, artists and employees.
</p>


# SQL Project: Music Store Analysis

SQL project that analyzes data from an online music store to answer business questions about customers, sales, artists and employees.

> Reference tutorial: https://www.youtube.com/watch?v=VFIuIjswMKM

## Database and Tools
* MySQL Server
* MySQL Workbench

## Database Tables
`artist`, `album`, `track`, `genre`, `media_type`, `playlist`, `employee`, `customer`, `invoice`, `invoice_line`

## SQL Concepts Used
* Joins across multiple tables
* GROUP BY, HAVING and aggregate functions (SUM, COUNT, MAX)
* Subqueries and CTEs (`WITH`)
* Window functions (`ROW_NUMBER`, `DENSE_RANK`)

## Questions Solved

### Question Set 1: Easy
1. Who is the senior most employee based on job title?
2. Which countries have the most invoices?
3. What are the top 3 values of total invoice?
4. Which city has the best customers? Return the city with the highest sum of invoice totals, along with that sum, for a promotional music festival.
5. Who is the best customer (the customer who has spent the most money)?

### Question Set 2: Moderate
1. Return the email, first name, last name and genre of all Rock music listeners, ordered alphabetically by email.
2. Return the artist name and total track count of the top 10 rock bands.
3. Return the name and milliseconds of all tracks longer than the average song length, longest first.

### Question Set 3: Advanced
1. Find how much each customer spent on each artist (customer name, artist name, total spent).
2. Find the most popular music genre for each country (return all genres if there is a tie).
3. Find the top-spending customer in each country (return all customers if there is a tie).

## How to Run
1. Create the database: `CREATE DATABASE music_database;`
2. Import the CSV files into the database using MySQL Workbench
3. Run the queries from the `.sql` file

## Author
Rohan Gaikwad | [GitHub](https://github.com/rohan-2124) | [LinkedIn](https://linkedin.com/in/rohan-gaikwad-587681328)
