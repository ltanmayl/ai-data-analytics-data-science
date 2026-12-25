# SQLite Basics --- Quick Reference

A beginner-friendly SQL cheat sheet for practising SQLite in
[SQLiteViz](https://sqliteviz.com/).

> **Important:** SQL keywords are usually written in uppercase for
> readability, but SQLite does not require uppercase. End statements
> with a semicolon (`;`).

## 1. Basic query structure

``` sql
SELECT column1, column2
FROM table_name
WHERE condition
ORDER BY column1 ASC
LIMIT 10;
```

Typical execution order:

1.  `FROM` --- choose the table(s).
2.  `WHERE` --- filter rows.
3.  `GROUP BY` --- group rows.
4.  `HAVING` --- filter groups.
5.  `SELECT` --- choose/output expressions.
6.  `DISTINCT` --- remove duplicate result rows.
7.  `ORDER BY` --- sort results.
8.  `LIMIT` / `OFFSET` --- restrict returned rows.

## 2. SELECT and FROM

``` sql
-- All columns
SELECT *
FROM jobs;

-- Selected columns
SELECT job_title, company_id, salary_year_avg
FROM jobs;

-- Calculated column
SELECT job_title, salary_year_avg / 12 AS monthly_salary
FROM jobs;

-- Constant value / expression
SELECT 100 AS target_salary;
```

`SELECT` chooses the columns or expressions to display. `FROM`
identifies the source table.

## 3. DISTINCT and column aliases

``` sql
-- Unique values
SELECT DISTINCT job_title
FROM jobs;

-- Unique combinations
SELECT DISTINCT job_title, company_id
FROM jobs;

-- Rename output columns
SELECT job_title AS role,
       salary_year_avg AS annual_salary
FROM jobs;
```

## 4. WHERE and comparison operators

`WHERE` filters individual rows.

  Operator   Meaning                     Example
  ---------- --------------------------- -------------------
  `=`        Equal to                    `salary = 50000`
  `!=`       Not equal to                `salary != 50000`
  `<>`       Not equal to (also valid)   `salary <> 50000`
  `>`        Greater than                `salary > 50000`
  `<`        Less than                   `salary < 50000`
  `>=`       Greater than or equal to    `salary >= 50000`
  `<=`       Less than or equal to       `salary <= 50000`

Examples:

``` sql
SELECT *
FROM jobs
WHERE salary_year_avg > 80000;

SELECT *
FROM jobs
WHERE job_title = 'Data Analyst';

SELECT *
FROM jobs
WHERE salary_year_avg <> 50000;
```

**Text values need single quotes.** Numeric values normally do not.

## 5. Logical operators

  Operator   Meaning
  ---------- -------------------------------------
  `AND`      Both conditions must be true
  `OR`       At least one condition must be true
  `NOT`      Reverses a condition

``` sql
SELECT *
FROM jobs
WHERE job_title = 'Data Analyst'
  AND salary_year_avg > 80000;

SELECT *
FROM jobs
WHERE job_title = 'Data Analyst'
   OR job_title = 'Business Analyst';

SELECT *
FROM jobs
WHERE NOT job_title = 'Data Engineer';

-- Use parentheses to make mixed conditions clear
SELECT *
FROM jobs
WHERE (job_title = 'Data Analyst' OR job_title = 'Business Analyst')
  AND salary_year_avg > 70000;
```

## 6. BETWEEN, IN and LIKE

### BETWEEN

Checks whether a value is within an inclusive range.

``` sql
SELECT *
FROM jobs
WHERE salary_year_avg BETWEEN 60000 AND 100000;
```

This includes both 60,000 and 100,000.

### IN

Matches any value in a list.

``` sql
SELECT *
FROM jobs
WHERE job_title IN ('Data Analyst', 'Business Analyst', 'Data Scientist');
```

`NOT IN` excludes the listed values:

``` sql
SELECT *
FROM jobs
WHERE job_title NOT IN ('Data Analyst', 'Business Analyst');
```

### LIKE and wildcards

`LIKE` searches for a text pattern.

  Pattern        Meaning
  -------------- ----------------------------------------------------
  `'Data%'`      Starts with `Data`
  `'%Analyst'`   Ends with `Analyst`
  `'%Data%'`     Contains `Data`
  `'_ata%'`      Second character is `a`; `_` matches one character

``` sql
SELECT *
FROM jobs
WHERE job_title LIKE '%Analyst%';

SELECT *
FROM jobs
WHERE job_title LIKE 'Data%';

SELECT *
FROM jobs
WHERE job_title NOT LIKE '%Manager%';
```

In SQLite, `LIKE` is case-insensitive for ASCII characters by default.
Its behaviour for non-ASCII Unicode characters differs.

## 7. NULL values

`NULL` means missing or unknown. Do not compare it with `=` or `!=`.

``` sql
-- Find missing salaries
SELECT *
FROM jobs
WHERE salary_year_avg IS NULL;

-- Find rows with a salary
SELECT *
FROM jobs
WHERE salary_year_avg IS NOT NULL;
```

Use `COALESCE` to return the first non-NULL value:

``` sql
SELECT job_title,
       COALESCE(salary_year_avg, 0) AS salary
FROM jobs;
```

## 8. ORDER BY

Sort the result.

``` sql
-- Ascending (smallest to largest; default)
SELECT *
FROM jobs
ORDER BY salary_year_avg ASC;

-- Descending (largest to smallest)
SELECT *
FROM jobs
ORDER BY salary_year_avg DESC;

-- Sort by multiple columns
SELECT *
FROM jobs
ORDER BY salary_year_avg DESC, job_title ASC;
```

`ASC` = ascending. `DESC` = descending. In SQLite, NULL values sort
before non-NULL values in ascending order and after them in descending
order.

## 9. LIMIT and OFFSET

``` sql
-- Return only 10 rows
SELECT *
FROM jobs
LIMIT 10;

-- Skip the first 10 rows and return the next 10
SELECT *
FROM jobs
LIMIT 10 OFFSET 10;
```

Useful for previewing a table or building pages of results. Add
`ORDER BY` when you need predictable results.

## 10. Aggregate functions

Aggregate functions calculate a value from multiple rows.

  Function          Purpose
  ----------------- ------------------------------------
  `COUNT(*)`        Counts all rows
  `COUNT(column)`   Counts non-NULL values in a column
  `SUM(column)`     Adds values
  `AVG(column)`     Calculates average
  `MIN(column)`     Finds minimum
  `MAX(column)`     Finds maximum

``` sql
SELECT COUNT(*) AS total_jobs
FROM jobs;

SELECT AVG(salary_year_avg) AS average_salary
FROM jobs;

SELECT MIN(salary_year_avg) AS lowest_salary,
       MAX(salary_year_avg) AS highest_salary
FROM jobs;

SELECT SUM(salary_year_avg) AS total_salary
FROM jobs;
```

## 11. GROUP BY and HAVING

`GROUP BY` creates groups. `HAVING` filters groups after aggregation.

``` sql
-- Number of jobs for each title
SELECT job_title, COUNT(*) AS job_count
FROM jobs
GROUP BY job_title;

-- Average salary for each title
SELECT job_title, AVG(salary_year_avg) AS average_salary
FROM jobs
GROUP BY job_title;

-- Keep only titles with at least 10 job postings
SELECT job_title, COUNT(*) AS job_count
FROM jobs
GROUP BY job_title
HAVING COUNT(*) >= 10;

-- Group, filter groups, then sort
SELECT job_title, AVG(salary_year_avg) AS average_salary
FROM jobs
WHERE salary_year_avg IS NOT NULL
GROUP BY job_title
HAVING COUNT(*) >= 5
ORDER BY average_salary DESC;
```

Use `WHERE` to filter rows before grouping; use `HAVING` to filter
groups.

## 12. Mathematical and string operators

``` sql
SELECT
    salary_year_avg + 1000 AS increased_salary,
    salary_year_avg - 1000 AS reduced_salary,
    salary_year_avg * 2 AS double_salary,
    salary_year_avg / 12 AS monthly_salary,
    salary_year_avg % 12 AS remainder
FROM jobs;
```

Common operators: `+`, `-`, `*`, `/`, `%`.

Concatenate text with `||`:

``` sql
SELECT job_title || ' - ' || company_id AS job_and_company
FROM jobs;
```

## 13. CASE expressions

`CASE` creates conditional output, similar to if/else logic.

``` sql
SELECT job_title,
       salary_year_avg,
       CASE
           WHEN salary_year_avg >= 100000 THEN 'High'
           WHEN salary_year_avg >= 60000 THEN 'Medium'
           WHEN salary_year_avg IS NOT NULL THEN 'Low'
           ELSE 'Not provided'
       END AS salary_category
FROM jobs;
```

## 14. Joins

Joins combine rows from related tables.

### INNER JOIN

Returns rows with matching values in both tables.

``` sql
SELECT j.job_title, c.name AS company_name
FROM jobs AS j
INNER JOIN company_dim AS c
    ON j.company_id = c.company_id;
```

### LEFT JOIN

Returns every row from the left table and matching rows from the right
table. Unmatched right-side columns become NULL.

``` sql
SELECT j.job_title, s.skills
FROM jobs AS j
LEFT JOIN skills_job_dim AS sj
    ON j.job_id = sj.job_id
LEFT JOIN skills_dim AS s
    ON sj.skill_id = s.skill_id;
```

### Other join types

-   `CROSS JOIN`: combines every left row with every right row
    (Cartesian product).
-   `RIGHT JOIN`: returns all rows from the right table and matching
    left rows (supported in SQLite 3.39.0 and later).
-   `FULL OUTER JOIN`: returns matched rows plus unmatched rows from
    both sides (supported in SQLite 3.39.0 and later).

## 15. Subqueries

A subquery is a query inside another query.

``` sql
-- Jobs paying more than the overall average salary
SELECT job_title, salary_year_avg
FROM jobs
WHERE salary_year_avg > (
    SELECT AVG(salary_year_avg)
    FROM jobs
);
```

## 16. Common table expressions (CTEs)

A CTE uses `WITH` to define a temporary named result for one statement.

``` sql
WITH average_salary AS (
    SELECT AVG(salary_year_avg) AS avg_salary
    FROM jobs
)
SELECT job_title, salary_year_avg
FROM jobs
WHERE salary_year_avg > (SELECT avg_salary FROM average_salary);
```

## 17. INSERT, UPDATE and DELETE

These modify table data. Be careful with `UPDATE` and `DELETE`: without
a `WHERE` clause, they affect every row.

``` sql
-- Insert a row
INSERT INTO jobs (job_id, job_title)
VALUES (1, 'Data Analyst');

-- Update selected rows
UPDATE jobs
SET job_title = 'Senior Data Analyst'
WHERE job_id = 1;

-- Delete selected rows
DELETE FROM jobs
WHERE job_id = 1;
```

## 18. CREATE, ALTER and DROP

These are data definition language (DDL) statements.

``` sql
-- Create a table
CREATE TABLE companies (
    company_id INTEGER PRIMARY KEY,
    company_name TEXT NOT NULL,
    location TEXT
);

-- Add a column
ALTER TABLE companies
ADD COLUMN industry TEXT;

-- Delete a table and its data
DROP TABLE companies;
```

SQLite supports a more limited set of `ALTER TABLE` operations than some
other database systems.

## 19. Data types and constraints in SQLite

Common SQLite storage classes:

  Type        Use
  ----------- ------------------------
  `NULL`      Missing value
  `INTEGER`   Whole numbers
  `REAL`      Floating-point numbers
  `TEXT`      Text
  `BLOB`      Binary data

SQLite uses flexible typing (type affinity). A declared column type does
not always enforce the same strict typing rules as databases such as
PostgreSQL. `STRICT` tables are available in SQLite 3.37.0 and later.

Common constraints:

-   `PRIMARY KEY` --- uniquely identifies a row.
-   `FOREIGN KEY` --- links a row to another table.
-   `NOT NULL` --- disallows NULL values.
-   `UNIQUE` --- prevents duplicate values.
-   `CHECK` --- requires a condition to be true.
-   `DEFAULT` --- supplies a default value.

``` sql
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    age INTEGER CHECK (age >= 18),
    department TEXT DEFAULT 'Unassigned',
    company_id INTEGER,
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);
```

SQLite foreign-key enforcement should be enabled for each connection:

``` sql
PRAGMA foreign_keys = ON;
```

## 20. Useful SQLite functions

### String functions

``` sql
SELECT UPPER(job_title), LOWER(job_title)
FROM jobs;

SELECT LENGTH(job_title)
FROM jobs;

SELECT TRIM(job_title)
FROM jobs;

SELECT SUBSTR(job_title, 1, 5)
FROM jobs;

SELECT REPLACE(job_title, 'Data', 'Analytics')
FROM jobs;
```

### Numeric functions

``` sql
SELECT ROUND(salary_year_avg, 2)
FROM jobs;

SELECT ABS(-25);
```

### Date and time functions

SQLite has no dedicated DATE or DATETIME storage type. Dates are
commonly stored as ISO-8601 text, Unix timestamps, or Julian day
numbers.

``` sql
SELECT DATE('now');

SELECT DATETIME('now');

SELECT STRFTIME('%Y', 'now') AS current_year;

SELECT DATE('2026-01-01', '+7 days');
```

## 21. UNION and UNION ALL

Combine the results of two compatible `SELECT` statements. Both queries
must return the same number of columns, with compatible values.

``` sql
-- UNION removes duplicate rows
SELECT job_title FROM current_jobs
UNION
SELECT job_title FROM archived_jobs;

-- UNION ALL keeps duplicates
SELECT job_title FROM current_jobs
UNION ALL
SELECT job_title FROM archived_jobs;
```

## 22. Comments

``` sql
-- Single-line comment

/*
   Multi-line
   comment
*/
```

## 23. Transactions

A transaction groups changes so they can be committed together or rolled
back.

``` sql
BEGIN TRANSACTION;

UPDATE employees
SET department = 'Analytics'
WHERE employee_id = 1;

COMMIT;

-- If you need to cancel uncommitted changes, use:
-- ROLLBACK;
```

## 24. Quick reminders

-   Use single quotes for text values: `'Data Analyst'`.
-   Use `IS NULL` / `IS NOT NULL`, not `= NULL`.
-   `WHERE` filters rows; `HAVING` filters grouped results.
-   `COUNT(*)` counts rows; `COUNT(column)` ignores NULL values.
-   `ORDER BY` sorts results; `GROUP BY` groups rows.
-   `DISTINCT` removes duplicate result rows.
-   `LIMIT` restricts the number of returned rows.
-   Use aliases (`AS`) to make output easier to read.
-   Use parentheses when combining `AND` and `OR`.
-   Always check the `WHERE` clause before running `UPDATE` or `DELETE`.
-   Add `ORDER BY` when the order of results matters.

------------------------------------------------------------------------

**Learning note:** This is a reference sheet, not a claim that every
command has been mastered. Add your own examples and notes as you
practise each topic in SQLiteViz.
