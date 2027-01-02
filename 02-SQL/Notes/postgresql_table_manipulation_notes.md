# PostgreSQL Table Manipulation --- Quick Notes

These notes cover the table and row manipulation commands practised
using the `students` table in PostgreSQL.

> **Practice database:** `sqlpractice`\
> **Original table:** `public.students`\
> After renaming it, the table becomes `public.college_students`.

------------------------------------------------------------------------

## 1. INSERT INTO --- Add new rows

Use `INSERT INTO` to add a new record to a table. `VALUES` supplies the
actual data.

``` sql
INSERT INTO public.students
    (student_id, name, age, course, fees)
VALUES
    (1, 'Ricky', 22, 'CSE', 75000),
    (2, 'Alex', 21, 'IT', 65000),
    (3, 'Sam', 23, 'Data Science', 80000);
```

**Remember:** - The column list tells PostgreSQL where each value
belongs. - Values must match the column order and compatible data
types. - Text values use single quotes. - Each row is enclosed in
parentheses.

Add one more student:

``` sql
INSERT INTO public.students
    (student_id, name, age, course, fees)
VALUES
    (4, 'John', 20, 'AI & ML', 70000);
```

Check the table:

``` sql
SELECT * FROM public.students;
```

------------------------------------------------------------------------

## 2. WHERE --- Filter rows

`WHERE` selects only rows that satisfy a condition.

``` sql
SELECT *
FROM public.students
WHERE age > 21;
```

Other examples:

``` sql
-- Find students in the CSE course
SELECT *
FROM public.students
WHERE course = 'CSE';

-- Find students whose fees are at least 70000
SELECT *
FROM public.students
WHERE fees >= 70000;

-- Combine conditions
SELECT *
FROM public.students
WHERE age >= 21 AND fees < 80000;
```

Common comparison operators: `=`, `<>` (not equal), `>`, `<`, `>=`,
`<=`.

**Important:** Use `IS NULL` or `IS NOT NULL` to test for NULL values,
not `= NULL`.

------------------------------------------------------------------------

## 3. UPDATE ... SET --- Change existing data

Use `UPDATE` to choose the table and `SET` to assign the new value.

``` sql
UPDATE public.students
SET fees = 85000
WHERE student_id = 1;
```

This changes the fees for the student whose ID is `1`.

Verify the change:

``` sql
SELECT *
FROM public.students
WHERE student_id = 1;
```

**Critical warning:** If you leave out `WHERE`, every row is updated.

``` sql
-- This changes the fees for EVERY student!
UPDATE public.students
SET fees = 90000;
```

You can update more than one column at once:

``` sql
UPDATE public.students
SET age = 23,
    fees = 95000
WHERE student_id = 4;
```

------------------------------------------------------------------------

## 4. ALTER TABLE --- Change table structure

`ALTER TABLE` changes the structure or properties of an existing table.
It does not, by itself, delete the whole table.

### 4.1 ADD COLUMN --- Add a column

``` sql
ALTER TABLE public.students
ADD COLUMN email VARCHAR(150);
```

Existing rows get `NULL` in the new column unless a default is
specified.

### 4.2 RENAME COLUMN --- Rename a column

``` sql
ALTER TABLE public.students
RENAME COLUMN course TO department;
```

The column is now called `department`.

### 4.3 RENAME TO --- Rename the table

``` sql
ALTER TABLE public.students
RENAME TO college_students;
```

The table is now `public.college_students`.

### 4.4 ALTER COLUMN ... TYPE --- Change a column's data type

``` sql
ALTER TABLE public.college_students
ALTER COLUMN age TYPE BIGINT;
```

This changes `age` from its previous type to `BIGINT`. PostgreSQL must
be able to convert the existing values.

### 4.5 DROP COLUMN --- Remove a column

``` sql
ALTER TABLE public.college_students
DROP COLUMN email;
```

This removes the column and the data stored in it. Be careful: this is
destructive.

### 4.6 Rename another column

If you want to rename `fees` to `tuition_fees`:

``` sql
ALTER TABLE public.college_students
RENAME COLUMN fees TO tuition_fees;
```

------------------------------------------------------------------------

## 5. DELETE --- Remove rows

`DELETE` removes rows from a table. Use `WHERE` to target particular
rows.

``` sql
DELETE FROM public.college_students
WHERE student_id = 2;
```

This removes the row with student ID `2`, but keeps the table and its
columns.

**Warning:** Without `WHERE`, all rows are deleted:

``` sql
DELETE FROM public.college_students;
```

------------------------------------------------------------------------

## 6. TRUNCATE --- Remove all rows quickly

``` sql
TRUNCATE TABLE public.college_students;
```

`TRUNCATE` removes every row but keeps the table structure. It does not
support a `WHERE` clause.

------------------------------------------------------------------------

## 7. DROP TABLE --- Remove the entire table

``` sql
DROP TABLE public.college_students;
```

This removes the table itself, including its data and structure. Do not
run this unless you really intend to remove the table.

------------------------------------------------------------------------

## 8. DELETE vs TRUNCATE vs DROP

  -----------------------------------------------------------------------
  Command             Removes rows?        Keeps table    Can target rows
                                            structure?      with `WHERE`?
  -------------- ------------------ ------------------ ------------------
  `DELETE`                      Yes                Yes                Yes

  `TRUNCATE`               All rows                Yes                 No

  `DROP TABLE`      Yes, with table                 No                 No
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 9. Quick command reference

  Command                   Purpose
  ------------------------- ---------------------------------------------------
  `INSERT INTO`             Add rows
  `VALUES`                  Provide the row values
  `SELECT`                  Read data
  `WHERE`                   Filter rows
  `UPDATE`                  Modify existing rows
  `SET`                     Assign new values in an `UPDATE`
  `ALTER TABLE`             Change table structure or properties
  `ADD COLUMN`              Add a column
  `RENAME COLUMN`           Rename a column
  `RENAME TO`               Rename a table
  `ALTER COLUMN ... TYPE`   Change a column's data type
  `DROP COLUMN`             Remove a column
  `DELETE`                  Remove selected rows, or all rows without `WHERE`
  `TRUNCATE TABLE`          Remove all rows while keeping the table
  `DROP TABLE`              Remove the entire table

------------------------------------------------------------------------

## 10. Safe practice habits

1.  Before an `UPDATE` or `DELETE`, run a `SELECT` with the same `WHERE`
    condition to check which rows will be affected.
2.  Be especially careful when an `UPDATE` or `DELETE` has no `WHERE`
    clause.
3.  Check the table after each change:

``` sql
SELECT *
FROM public.college_students;
```

4.  Use `DROP COLUMN`, `TRUNCATE`, and `DROP TABLE` carefully because
    they remove data.
5.  Run one practice statement at a time while learning, so you can see
    exactly what changed.

## 11. Practice questions

Try these without looking at the examples above:

1.  Insert a student with ID `5`, name `Emma`, age `22`, department
    `Data Analytics`, and fees `90000`.
2.  Select students whose age is greater than `21`.
3.  Change Emma's `tuition_fees` to `95000`.
4.  Add a column named `phone` with type `VARCHAR(20)`.
5.  Rename `phone` to `phone_number`.
6.  Change the data type of `age` to `SMALLINT`.
7.  Delete the student whose ID is `3`.
8.  Explain the difference between `DELETE`, `TRUNCATE`, and
    `DROP TABLE`.

------------------------------------------------------------------------

**One-line memory trick:** - `INSERT` adds rows. - `UPDATE` changes row
values. - `ALTER` changes table structure. - `DELETE` removes rows. -
`TRUNCATE` empties a table. - `DROP` removes the table.
