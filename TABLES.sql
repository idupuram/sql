-- Chapter 5: 3.TABLES
CREATE TABLE employees(
	employee_id INT,
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	hourly_pay DECIMAL(5, 2),
	hire_date DATE
);

SELECT * FROM employees;

SELECT * FROM workers;


-- Rename a table

ALTER TABLE employees RENAME TO workers;

ALTER TABLE  workers RENAME TO employees;

--Drop a table

DROP TABLE employees;

--Alter a table(Add a new column)

ALTER TABLE employees
ADD phone_number VARCHAR(15);

-- Modify the column name

ALTER TABLE employees
ALTER COLUMN phone_number TO email;

-- Modify the data type

	-- mysql
	ALTER TABLE employees
	MODIFY COLUMN email VARCHAR(100);
	
	--postgre
	ALTER TABLE employees
	ALTER COLUMN email TYPE VARCHAR(100);

	--extra examples by claude/chatgpt
	ALTER TABLE employees
	ALTER COLUMN email TYPE VARCHAR(100),
	ALTER COLUMN email SET NOT NULL,
	ALTER COLUMN email SET DEFAULT 'none@example.com';

--Change the position/order of the column
	--mySql
	ALTER TABLE employees
	MODIFY email VARCHAR(100)
	AFTER last_name;

	--postgre
		-- We cannot do that in postgre but we can create a view
		-- or create a new table copy data in to it and delete the current table and rename the new table to old name

	--if you want it to be the first column
	-- mysql
	ALTER TABLE employees
	MODIFY email VARCHAR(100)
	FIRST;

--If you want to drop a column
	--mysql/postgre
	ALTER TABLE employees
	DROP COLUMN email;
	
-- Chapter 6: 4.INSERT ROWS

	--insert one row
	INSERT INTO employees
	VALUES(1, 'Dan', 'Fir', 38, '2023-01-02');
	
	TRUNCATE employees;
	
	INSERT INTO employees
	VALUES(1, 'Eugene', 'Krabs', 25.5, '2023-01-02');

	--insert multiple
	INSERT INTO employees
	VALUES(2, 'Squidward', 'Tentacles', 15, '2023-01-03'),
			(3, 'Spongebob', 'Squarepants', 12.5, '2023-01-04'),
			(4, 'Patrick', 'Star', 12.5, '2023-01-05'),
			(5, 'Sandy', 'Cheeks', 17.25, '2023-01-06');

	INSERT INTO employees
	VALUES(6, 'Sheldon', 'Plankton');

	INSERT INTO employees (employee_id, first_name, hourly_pay, hire_date)
	VALUES(7, 'Squidward', 15, '2023-01-03');

--Chapter 7: 5. SELECT

	SELECT * FROM 	employees;
	
	SELECT first_name, last_name
	FROM employees;
	
	SELECT last_name,first_name
	FROM employees;

	SELECT *
	FROM employees
	WHERE employee_id = 1;

	SELECT *
	FROM employees
	WHERE first_name = 'Spongebob';

	SELECT * FROM 	employees;
	SELECT *
	FROM employees
	WHERE hourly_pay >= 15;

	SELECT *
	FROM employees
	WHERE hire_date <= '2023-01-04';

	SELECT *
	FROM employees
	WHERE employee_id != 1;

	SELECT *
	FROM employees
	WHERE hire_date IS NULL;

	SELECT *
	FROM employees
	WHERE hire_date IS NOT NULL;