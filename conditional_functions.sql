MariaDB [case_study]> SELECT salary,
    ->   CASE
    ->     WHEN salary > 70000 THEN 'High'
    ->     WHEN salary BETWEEN 50000 AND 70000 THEN 'Medium'
    ->     ELSE 'Low'
    ->   END AS level
    -> FROM employee;
+---------+-------+
| salary  | level |
+---------+-------+
| 4500.00 | Low   |
| 5200.00 | Low   |
| 6700.00 | Low   |
| 3800.00 | Low   |
| 4000.00 | Low   |
| 6000.00 | Low   |
| 4900.00 | Low   |
| 3100.00 | Low   |
| 2700.00 | Low   |
| 3600.00 | Low   |
+---------+-------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT COALESCE(email, 'No Email') AS checked_email FROM employee;
+---------------------------+
| checked_email             |
+---------------------------+
| alice.johnson@company.com |
| bob.smith@company.com     |
| carol.adams@company.com   |
| david.lee@company.com     |
| eve.martins@company.com   |
| frank.green@company.com   |
| grace.brown@company.com   |
| hank.wilson@company.com   |
| ivy.clark@company.com     |
| jake.white@company.com    |
+---------------------------+
10 rows in set (0.011 sec)

MariaDB [case_study]> SELECT first_name,
    ->   CASE WHEN hire_date < '2015-01-01' THEN 'Veteran' ELSE 'New' END AS experience
    -> FROM employee;
+------------+------------+
| first_name | experience |
+------------+------------+
| Alice      | New        |
| Bob        | New        |
| Carol      | Veteran    |
| David      | New        |
| Eve        | New        |
| Frank      | New        |
| Grace      | Veteran    |
| Hank       | Veteran    |
| Ivy        | New        |
| Jake       | New        |
+------------+------------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT COALESCE(salary, 3000) AS fixed_salary FROM employee;
+--------------+
| fixed_salary |
+--------------+
|      4500.00 |
|      5200.00 |
|      6700.00 |
|      3800.00 |
|      4000.00 |
|      6000.00 |
|      4900.00 |
|      3100.00 |
|      2700.00 |
|      3600.00 |
+--------------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT department_name,
    ->   CASE
    ->     WHEN department_name = 'IT' THEN 'Tech'
    ->     WHEN department_name = 'HR' THEN 'Admin'
    ->     ELSE 'Other'
    ->   END AS dept_category
    -> FROM departments;
+--------------------------+---------------+
| department_name          | dept_category |
+--------------------------+---------------+
| Human Resources          | Other         |
| Finance                  | Other         |
| Information Technology   | Other         |
| Marketing                | Other         |
| Legal                    | Other         |
| Operations               | Other         |
| Customer Service         | Other         |
| Sales                    | Other         |
| Research and Development | Other         |
| Procurement              | Other         |
+--------------------------+---------------+
10 rows in set (0.002 sec)

MariaDB [case_study]> SELECT e.employee_id,
    ->   CASE
    ->     WHEN ep.project_id IS NULL THEN 'Unassigned'
    ->     ELSE 'Assigned'
    ->   END AS assignment_status
    -> FROM employee e
    -> LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id;
+-------------+-------------------+
| employee_id | assignment_status |
+-------------+-------------------+
|         101 | Assigned          |
|         103 | Assigned          |
|         102 | Assigned          |
|         105 | Assigned          |
|         104 | Assigned          |
|         107 | Assigned          |
|         108 | Assigned          |
|         110 | Assigned          |
|         106 | Assigned          |
|         109 | Assigned          |
+-------------+-------------------+
10 rows in set (0.003 sec)

MariaDB [case_study]> SELECT salary,
    ->   CASE
    ->     WHEN salary > 70000 THEN 'Band A'
    ->     WHEN salary > 50000 THEN 'Band B'
    ->     ELSE 'Band C'
    ->   END AS tax_band
    -> FROM employee;
+---------+----------+
| salary  | tax_band |
+---------+----------+
| 4500.00 | Band C   |
| 5200.00 | Band C   |
| 6700.00 | Band C   |
| 3800.00 | Band C   |
| 4000.00 | Band C   |
| 6000.00 | Band C   |
| 4900.00 | Band C   |
| 3100.00 | Band C   |
| 2700.00 | Band C   |
| 3600.00 | Band C   |
+---------+----------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT project_name,
    ->   CASE
    ->     WHEN DATEDIFF(end_date, start_date) < 100 THEN 'Short'
    ->     WHEN DATEDIFF(end_date, start_date) BETWEEN 100 AND 300 THEN 'Medium'
    ->     ELSE 'Long'
    ->   END AS duration_label
    -> FROM projects;
+---------------------------+----------------+
| project_name              | duration_label |
+---------------------------+----------------+
| HR Revamp                 | Long           |
| Finance Automation        | Long           |
| IT Infrastructure Upgrade | Long           |
| Marketing Blitz 2025      | Medium         |
| Legal Compliance          | Medium         |
| Customer Portal           | Long           |
| Sales Booster             | Long           |
| R&D Pilot                 | Long           |
| Procurement Tracker       | Medium         |
| Operations Streamline     | Long           |
+---------------------------+----------------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT employee_id,
    ->   CASE WHEN MOD(employee_id, 2) = 0 THEN 'Even' ELSE 'Odd' END AS id_type
    -> FROM employee;
+-------------+---------+
| employee_id | id_type |
+-------------+---------+
|         101 | Odd     |
|         103 | Odd     |
|         102 | Even    |
|         105 | Odd     |
|         104 | Even    |
|         107 | Odd     |
|         108 | Even    |
|         110 | Even    |
|         106 | Even    |
|         109 | Odd     |
+-------------+---------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT
    ->   CONCAT(COALESCE(first_name, 'NoName'), ' ', COALESCE(last_name, 'NoSurname')) AS full_name
    -> FROM employee;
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
10 rows in set (0.002 sec)

MariaDB [case_study]> SELECT first_name,
    ->   CASE WHEN LENGTH(first_name) > 10 THEN 'Long Name' ELSE 'Normal' END AS name_length
    -> FROM employee;
+------------+-------------+
| first_name | name_length |
+------------+-------------+
| Alice      | Normal      |
| Bob        | Normal      |
| Carol      | Normal      |
| David      | Normal      |
| Eve        | Normal      |
| Frank      | Normal      |
| Grace      | Normal      |
| Hank       | Normal      |
| Ivy        | Normal      |
| Jake       | Normal      |
+------------+-------------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT email,
    ->   CASE
    ->     WHEN UPPER(email) LIKE '%TEST%' THEN 'Dummy'
    ->     ELSE 'Real'
    ->   END AS email_status
    -> FROM employee;
+---------------------------+--------------+
| email                     | email_status |
+---------------------------+--------------+
| alice.johnson@company.com | Real         |
| bob.smith@company.com     | Real         |
| carol.adams@company.com   | Real         |
| david.lee@company.com     | Real         |
| eve.martins@company.com   | Real         |
| frank.green@company.com   | Real         |
| grace.brown@company.com   | Real         |
| hank.wilson@company.com   | Real         |
| ivy.clark@company.com     | Real         |
| jake.white@company.com    | Real         |
+---------------------------+--------------+
10 rows in set (0.003 sec)

MariaDB [case_study]> SELECT first_name,
    ->   CASE
    ->     WHEN YEAR(hire_date) < 2015 THEN 'Senior'
    ->     WHEN YEAR(hire_date) BETWEEN 2015 AND 2020 THEN 'Mid'
    ->     ELSE 'Junior'
    ->   END AS seniority
    -> FROM employee;
+------------+-----------+
| first_name | seniority |
+------------+-----------+
| Alice      | Mid       |
| Bob        | Mid       |
| Carol      | Senior    |
| David      | Mid       |
| Eve        | Mid       |
| Frank      | Mid       |
| Grace      | Senior    |
| Hank       | Senior    |
| Ivy        | Junior    |
| Jake       | Junior    |
+------------+-----------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT salary,
    ->   CASE
    ->     WHEN salary < 40000 THEN '10% Raise'
    ->     WHEN salary < 60000 THEN '5% Raise'
    ->     ELSE '2% Raise'
    ->   END AS raise_policy
    -> FROM employee;
+---------+--------------+
| salary  | raise_policy |
+---------+--------------+
| 4500.00 | 10% Raise    |
| 5200.00 | 10% Raise    |
| 6700.00 | 10% Raise    |
| 3800.00 | 10% Raise    |
| 4000.00 | 10% Raise    |
| 6000.00 | 10% Raise    |
| 4900.00 | 10% Raise    |
| 3100.00 | 10% Raise    |
| 2700.00 | 10% Raise    |
| 3600.00 | 10% Raise    |
+---------+--------------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT first_name,
    ->   CASE
    ->     WHEN MONTH(hire_date) = MONTH(CURDATE()) THEN 'Anniversary Month'
    ->     ELSE 'Not Anniversary'
    ->   END AS anniversary_status
    -> FROM employee;
+------------+--------------------+
| first_name | anniversary_status |
+------------+--------------------+
| Alice      | Not Anniversary    |
| Bob        | Not Anniversary    |
| Carol      | Not Anniversary    |
| David      | Not Anniversary    |
| Eve        | Not Anniversary    |
| Frank      | Anniversary Month  |
| Grace      | Not Anniversary    |
| Hank       | Not Anniversary    |
| Ivy        | Not Anniversary    |
| Jake       | Not Anniversary    |
+------------+--------------------+
10 rows in set (0.001 sec)