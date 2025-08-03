MariaDB [casestudy]> SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM employees;
ERROR 1146 (42S02): Table 'casestudy.employees' doesn't exist
MariaDB [casestudy]> SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM employee;
+---------------+
| full_name     |
+---------------+
| Alice Johnson |
| Bob Smith     |
| Carol Adams   |
| David Lee     |
| Eve Martins   |
| Frank Green   |
| Grace Brown   |
| Hank Wilson   |
| Ivy Clark     |
| Jake White    |
+---------------+
10 rows in set (0.113 sec)

MariaDB [casestudy]> SELECT LOWER(first_name) AS lower_first_name, LOWER(last_name) AS lower_last_name FROM employee;
+------------------+-----------------+
| lower_first_name | lower_last_name |
+------------------+-----------------+
| alice            | johnson         |
| bob              | smith           |
| carol            | adams           |
| david            | lee             |
| eve              | martins         |
| frank            | green           |
| grace            | brown           |
| hank             | wilson          |
| ivy              | clark           |
| jake             | white           |
+------------------+-----------------+
10 rows in set (0.004 sec)

MariaDB [casestudy]> SELECT LEFT(first_name, 3) AS short_first_name FROM employee;
+------------------+
| short_first_name |
+------------------+
| Ali              |
| Bob              |
| Car              |
| Dav              |
| Eve              |
| Fra              |
| Gra              |
| Han              |
| Ivy              |
| Jak              |
+------------------+
10 rows in set (0.001 sec)

MariaDB [casestudy]> SELECT REPLACE(email, '@company.com', '@org.com') AS updated_email FROM employee;
+-----------------------+
| updated_email         |
+-----------------------+
| alice.johnson@org.com |
| bob.smith@org.com     |
| carol.adams@org.com   |
| david.lee@org.com     |
| eve.martins@org.com   |
| frank.green@org.com   |
| grace.brown@org.com   |
| hank.wilson@org.com   |
| ivy.clark@org.com     |
| jake.white@org.com    |
+-----------------------+
10 rows in set (0.004 sec)

MariaDB [casestudy]> SELECT TRIM('   Example Text   ') AS trimmed_string;
+----------------+
| trimmed_string |
+----------------+
| Example Text   |
+----------------+
1 row in set (0.006 sec)

MariaDB [casestudy]> SELECT first_name, last_name, CHAR_LENGTH(CONCAT(first_name, last_name)) AS full_name_length FROM employee;
+------------+-----------+------------------+
| first_name | last_name | full_name_length |
+------------+-----------+------------------+
| Alice      | Johnson   |               12 |
| Bob        | Smith     |                8 |
| Carol      | Adams     |               10 |
| David      | Lee       |                8 |
| Eve        | Martins   |               10 |
| Frank      | Green     |               10 |
| Grace      | Brown     |               10 |
| Hank       | Wilson    |               10 |
| Ivy        | Clark     |                8 |
| Jake       | White     |                9 |
+------------+-----------+------------------+
10 rows in set (0.004 sec)

MariaDB [casestudy]> SELECT email, INSTR(email, '@') AS at_position FROM employee;
+---------------------------+-------------+
| email                     | at_position |
+---------------------------+-------------+
| alice.johnson@company.com |          14 |
| bob.smith@company.com     |          10 |
| carol.adams@company.com   |          12 |
| david.lee@company.com     |          10 |
| eve.martins@company.com   |          12 |
| frank.green@company.com   |          12 |
| grace.brown@company.com   |          12 |
| hank.wilson@company.com   |          12 |
| ivy.clark@company.com     |          10 |
| jake.white@company.com    |          11 |
+---------------------------+-------------+
10 rows in set (0.004 sec)

MariaDB [casestudy]> SELECT
    ->   CASE
    ->     WHEN first_name IN ('Alice', 'Carol', 'Eve', 'Grace', 'Ivy') THEN CONCAT('Ms. ', first_name, ' ', last_name)
    ->     ELSE CONCAT('Mr. ', first_name, ' ', last_name)
    ->   END AS titled_name
    -> FROM employee;
+-------------------+
| titled_name       |
+-------------------+
| Ms. Alice Johnson |
| Mr. Bob Smith     |
| Ms. Carol Adams   |
| Mr. David Lee     |
| Ms. Eve Martins   |
| Mr. Frank Green   |
| Ms. Grace Brown   |
| Mr. Hank Wilson   |
| Ms. Ivy Clark     |
| Mr. Jake White    |
+-------------------+
10 rows in set (0.007 sec)

MariaDB [casestudy]> SELECT UPPER(project_name) AS project_uppercase FROM projects;
+---------------------------+
| project_uppercase         |
+---------------------------+
| HR REVAMP                 |
| FINANCE AUTOMATION        |
| IT INFRASTRUCTURE UPGRADE |
| MARKETING BLITZ 2025      |
| LEGAL COMPLIANCE          |
| CUSTOMER PORTAL           |
| SALES BOOSTER             |
| R&D PILOT                 |
| PROCUREMENT TRACKER       |
| OPERATIONS STREAMLINE     |
+---------------------------+
10 rows in set (0.005 sec)

MariaDB [casestudy]> SELECT REPLACE(project_name, '-', '') AS cleaned_project_name FROM projects;
+---------------------------+
| cleaned_project_name      |
+---------------------------+
| HR Revamp                 |
| Finance Automation        |
| IT Infrastructure Upgrade |
| Marketing Blitz 2025      |
| Legal Compliance          |
| Customer Portal           |
| Sales Booster             |
| R&D Pilot                 |
| Procurement Tracker       |
| Operations Streamline     |
+---------------------------+
10 rows in set (0.001 sec)

MariaDB [casestudy]> SELECT CONCAT('Emp: ', first_name, ' ', last_name, ' (', department_name, ')') AS employee_label
    -> FROM employees
    -> JOIN departments ON employees.department_id = departments.department_id;
ERROR 1146 (42S02): Table 'casestudy.employees' doesn't exist
MariaDB [casestudy]> SELECT CONCAT('Emp: ', first_name, ' ', last_name, ' (', department_name, ')') AS employee_label
    -> FROM employee
    -> JOIN departments ON employee.department_id = departments.department_id;
+-------------------------------------------+
| employee_label                            |
+-------------------------------------------+
| Emp: Alice Johnson (Human Resources)      |
| Emp: Bob Smith (Information Technology)   |
| Emp: Carol Adams (Finance)                |
| Emp: David Lee (Marketing)                |
| Emp: Eve Martins (Information Technology) |
| Emp: Frank Green (Sales)                  |
| Emp: Grace Brown (Legal)                  |
| Emp: Hank Wilson (Operations)             |
| Emp: Ivy Clark (Research and Development) |
| Emp: Jake White (Customer Service)        |
+-------------------------------------------+
10 rows in set (0.006 sec)

MariaDB [casestudy]> SELECT email, CHAR_LENGTH(email) AS email_length FROM employee;
+---------------------------+--------------+
| email                     | email_length |
+---------------------------+--------------+
| alice.johnson@company.com |           25 |
| bob.smith@company.com     |           21 |
| carol.adams@company.com   |           23 |
| david.lee@company.com     |           21 |
| eve.martins@company.com   |           23 |
| frank.green@company.com   |           23 |
| grace.brown@company.com   |           23 |
| hank.wilson@company.com   |           23 |
| ivy.clark@company.com     |           21 |
| jake.white@company.com    |           22 |
+---------------------------+--------------+
10 rows in set (0.001 sec)

MariaDB [casestudy]> SELECT
    ->   SUBSTRING_INDEX(SUBSTRING_INDEX(email, '@', 1), '.', -1) AS last_name_from_email
    -> FROM employee;
+----------------------+
| last_name_from_email |
+----------------------+
| johnson              |
| smith                |
| adams                |
| lee                  |
| martins              |
| green                |
| brown                |
| wilson               |
| clark                |
| white                |
+----------------------+
10 rows in set (0.003 sec)

MariaDB [casestudy]> SELECT CONCAT(UPPER(last_name), ', ', first_name) AS formatted_name FROM employee;
+----------------+
| formatted_name |
+----------------+
| JOHNSON, Alice |
| SMITH, Bob     |
| ADAMS, Carol   |
| LEE, David     |
| MARTINS, Eve   |
| GREEN, Frank   |
| BROWN, Grace   |
| WILSON, Hank   |
| CLARK, Ivy     |
| WHITE, Jake    |
+----------------+

MariaDB [casestudy]> SELECT
    ->   CONCAT(first_name, ' ', last_name,
    ->     CASE
    ->       WHEN projects.end_date IS NULL THEN ' (Active)'
    ->       ELSE ''
    ->     END
    ->   ) AS employee_status
    -> FROM employee
    -> JOIN employee_projects ON employee.employee_id = employee_projects.employee_id
    -> JOIN projects ON employee_projects.project_id = projects.project_id;SELECT
+----------------------+
| employee_status      |
+----------------------+
| Alice Johnson        |
| Bob Smith (Active)   |
| Carol Adams          |
| David Lee            |
| Eve Martins (Active) |
| Frank Green          |
| Grace Brown          |
| Hank Wilson          |
| Ivy Clark (Active)   |
| Jake White           |
+----------------------+
10 rows in set (0.003 sec)