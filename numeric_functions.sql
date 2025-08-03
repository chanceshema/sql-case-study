MariaDB [casestudy]> SELECT first_name, last_name, ROUND(salary) AS rounded_salary FROM employee;
+------------+-----------+----------------+
| first_name | last_name | rounded_salary |
+------------+-----------+----------------+
| Alice      | Johnson   |           4500 |
| Bob        | Smith     |           5200 |
| Carol      | Adams     |           6700 |
| David      | Lee       |           3800 |
| Eve        | Martins   |           4000 |
| Frank      | Green     |           6000 |
| Grace      | Brown     |           4900 |
| Hank       | Wilson    |           3100 |
| Ivy        | Clark     |           2700 |
| Jake       | White     |           3600 |
+------------+-----------+----------------+
10 rows in set (0.001 sec)

MariaDB [casestudy]> SELECT first_name, last_name, salary
    -> FROM employee
    -> WHERE MOD(ROUND(salary), 2) = 0;
+------------+-----------+---------+
| first_name | last_name | salary  |
+------------+-----------+---------+
| Alice      | Johnson   | 4500.00 |
| Bob        | Smith     | 5200.00 |
| Carol      | Adams     | 6700.00 |
| David      | Lee       | 3800.00 |
| Eve        | Martins   | 4000.00 |
| Frank      | Green     | 6000.00 |
| Grace      | Brown     | 4900.00 |
| Hank       | Wilson    | 3100.00 |
| Ivy        | Clark     | 2700.00 |
| Jake       | White     | 3600.00 |
+------------+-----------+---------+
10 rows in set (0.004 sec)

MariaDB [casestudy]> SELECT project_name, DATEDIFF(end_date, start_date) AS duration_days
    -> FROM projects;
+---------------------------+---------------+
| project_name              | duration_days |
+---------------------------+---------------+
| HR Revamp                 |           364 |
| Finance Automation        |           350 |
| IT Infrastructure Upgrade |          NULL |
| Marketing Blitz 2025      |           149 |
| Legal Compliance          |           184 |
| Customer Portal           |           364 |
| Sales Booster             |           364 |
| R&D Pilot                 |          NULL |
| Procurement Tracker       |           245 |
| Operations Streamline     |           365 |
+---------------------------+---------------+
10 rows in set (0.004 sec)

MariaDB [casestudy]> SELECT ABS(
    ->   (SELECT salary FROM employee WHERE first_name = 'Alice')
    ->   -
    ->   (SELECT salary FROM employee WHERE first_name = 'Bob')
    -> ) AS salary_difference;
+-------------------+
| salary_difference |
+-------------------+
|            700.00 |
+-------------------+
1 row in set (0.006 sec)

MariaDB [casestudy]> SELECT first_name, last_name, salary, salary * 1.10 AS increased_salary FROM employee;
+------------+-----------+---------+------------------+
| first_name | last_name | salary  | increased_salary |
+------------+-----------+---------+------------------+
| Alice      | Johnson   | 4500.00 |        4950.0000 |
| Bob        | Smith     | 5200.00 |        5720.0000 |
| Carol      | Adams     | 6700.00 |        7370.0000 |
| David      | Lee       | 3800.00 |        4180.0000 |
| Eve        | Martins   | 4000.00 |        4400.0000 |
| Frank      | Green     | 6000.00 |        6600.0000 |
| Grace      | Brown     | 4900.00 |        5390.0000 |
| Hank       | Wilson    | 3100.00 |        3410.0000 |
| Ivy        | Clark     | 2700.00 |        2970.0000 |
| Jake       | White     | 3600.00 |        3960.0000 |
+------------+-----------+---------+------------------+
10 rows in set (0.003 sec)

MariaDB [casestudy]> SELECT FLOOR(1000 + (RAND() * 9000)) AS random_test_id;
+----------------+
| random_test_id |
+----------------+
|           7006 |
+----------------+
1 row in set (0.004 sec)

MariaDB [casestudy]>
MariaDB [casestudy]> SELECT first_name, last_name, salary,
    ->   CEIL(salary) AS ceiling_salary,
    ->   FLOOR(salary) AS floor_salary
    -> FROM employee;
+------------+-----------+---------+----------------+--------------+
| first_name | last_name | salary  | ceiling_salary | floor_salary |
+------------+-----------+---------+----------------+--------------+
| Alice      | Johnson   | 4500.00 |           4500 |         4500 |
| Bob        | Smith     | 5200.00 |           5200 |         5200 |
| Carol      | Adams     | 6700.00 |           6700 |         6700 |
| David      | Lee       | 3800.00 |           3800 |         3800 |
| Eve        | Martins   | 4000.00 |           4000 |         4000 |
| Frank      | Green     | 6000.00 |           6000 |         6000 |
| Grace      | Brown     | 4900.00 |           4900 |         4900 |
| Hank       | Wilson    | 3100.00 |           3100 |         3100 |
| Ivy        | Clark     | 2700.00 |           2700 |         2700 |
| Jake       | White     | 3600.00 |           3600 |         3600 |
+------------+-----------+---------+----------------+--------------+
10 rows in set (0.001 sec)

MariaDB [casestudy]> SELECT LENGTH('0788123456') AS phone_length;
+--------------+
| phone_length |
+--------------+
|           10 |
+--------------+
1 row in set (0.001 sec)

MariaDB [casestudy]> SELECT first_name, salary,
    ->   CASE
    ->     WHEN salary >= 6000 THEN 'High'
    ->     WHEN salary >= 4000 THEN 'Medium'
    ->     ELSE 'Low'
    ->   END AS salary_level
    -> FROM employee;
+------------+---------+--------------+
| first_name | salary  | salary_level |
+------------+---------+--------------+
| Alice      | 4500.00 | Medium       |
| Bob        | 5200.00 | Medium       |
| Carol      | 6700.00 | High         |
| David      | 3800.00 | Low          |
| Eve        | 4000.00 | Medium       |
| Frank      | 6000.00 | High         |
| Grace      | 4900.00 | Medium       |
| Hank       | 3100.00 | Low          |
| Ivy        | 2700.00 | Low          |
| Jake       | 3600.00 | Low          |
+------------+---------+--------------+
10 rows in set (0.003 sec)

MariaDB [casestudy]> SELECT first_name, salary, LENGTH(FLOOR(salary)) AS digit_count FROM employee;
+------------+---------+-------------+
| first_name | salary  | digit_count |
+------------+---------+-------------+
| Alice      | 4500.00 |           4 |
| Bob        | 5200.00 |           4 |
| Carol      | 6700.00 |           4 |
| David      | 3800.00 |           4 |
| Eve        | 4000.00 |           4 |
| Frank      | 6000.00 |           4 |
| Grace      | 4900.00 |           4 |
| Hank       | 3100.00 |           4 |
| Ivy        | 2700.00 |           4 |
| Jake       | 3600.00 |           4 |
+------------+---------+-------------+
10 rows in set (0.001 sec)

MariaDB [casestudy]> SELECT first_name, salary, LENGTH(FLOOR(salary)) AS digit_count FROM employee;