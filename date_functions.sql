MariaDB [case_study]> SELECT CURRENT_DATE() AS today;
+------------+
| today      |
+------------+
| 2025-07-27 |
+------------+
1 row in set (0.001 sec)

MariaDB [case_study]> SELECT first_name, DATEDIFF(CURRENT_DATE(), hire_date) AS days_worked FROM employee;
+------------+-------------+
| first_name | days_worked |
+------------+-------------+
| Alice      |        3787 |
| Bob        |        2591 |
| Carol      |        4703 |
| David      |        2030 |
| Eve        |        2055 |
| Frank      |        2941 |
| Grace      |        3920 |
| Hank       |        4543 |
| Ivy        |        1427 |
| Jake       |        1165 |
+------------+-------------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT * FROM employee WHERE YEAR(hire_date) = YEAR(CURDATE());
Empty set (0.011 sec)

MariaDB [case_study]> SELECT NOW() AS current_datetime;
+---------------------+
| current_datetime    |
+---------------------+
| 2025-07-27 21:37:30 |
+---------------------+
1 row in set (0.002 sec)

MariaDB [case_study]> SELECT hire_date, YEAR(hire_date) AS year, MONTH(hire_date) AS month, DAY(hire_date) AS day FROM employee;
+------------+------+-------+------+
| hire_date  | year | month | day  |
+------------+------+-------+------+
| 2015-03-15 | 2015 |     3 |   15 |
| 2018-06-23 | 2018 |     6 |   23 |
| 2012-09-10 | 2012 |     9 |   10 |
| 2020-01-05 | 2020 |     1 |    5 |
| 2019-12-11 | 2019 |    12 |   11 |
| 2017-07-08 | 2017 |     7 |    8 |
| 2014-11-02 | 2014 |    11 |    2 |
| 2013-02-17 | 2013 |     2 |   17 |
| 2021-08-30 | 2021 |     8 |   30 |
| 2022-05-19 | 2022 |     5 |   19 |
+------------+------+-------+------+
10 rows in set (0.011 sec)

MariaDB [case_study]> SELECT * FROM employee WHERE hire_date < '2020-01-01';
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
| employee_id | first_name | last_name | email                     | hire_date  | salary  | department_id |
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
|         101 | Alice      | Johnson   | alice.johnson@company.com | 2015-03-15 | 4500.00 |             1 |
|         102 | Bob        | Smith     | bob.smith@company.com     | 2018-06-23 | 5200.00 |             3 |
|         103 | Carol      | Adams     | carol.adams@company.com   | 2012-09-10 | 6700.00 |             2 |
|         105 | Eve        | Martins   | eve.martins@company.com   | 2019-12-11 | 4000.00 |             3 |
|         106 | Frank      | Green     | frank.green@company.com   | 2017-07-08 | 6000.00 |             8 |
|         107 | Grace      | Brown     | grace.brown@company.com   | 2014-11-02 | 4900.00 |             5 |
|         108 | Hank       | Wilson    | hank.wilson@company.com   | 2013-02-17 | 3100.00 |             6 |
+-------------+------------+-----------+---------------------------+------------+---------+---------------+
7 rows in set (0.002 sec)

MariaDB [case_study]> SELECT * FROM projects WHERE end_date BETWEEN CURDATE() - INTERVAL 30 DAY AND CURDATE();
+------------+----------------------+------------+------------+
| project_id | project_name         | start_date | end_date   |
+------------+----------------------+------------+------------+
|        204 | Marketing Blitz 2025 | 2025-02-01 | 2025-06-30 |
+------------+----------------------+------------+------------+
1 row in set (0.011 sec)

MariaDB [case_study]> SELECT project_name, DATEDIFF(end_date, start_date) AS total_days FROM projects;
+---------------------------+------------+
| project_name              | total_days |
+---------------------------+------------+
| HR Revamp                 |        364 |
| Finance Automation        |        350 |
| IT Infrastructure Upgrade |       NULL |
| Marketing Blitz 2025      |        149 |
| Legal Compliance          |        184 |
| Customer Portal           |        364 |
| Sales Booster             |        364 |
| R&D Pilot                 |       NULL |
| Procurement Tracker       |        245 |
| Operations Streamline     |        365 |
+---------------------------+------------+
10 rows in set (0.001 sec)

MariaDB [case_study]> SELECT
    ->   CONCAT(MONTHNAME('2025-07-23'), ' ', DAY('2025-07-23'), ', ', YEAR('2025-07-23')) AS formatted_date;
+----------------+
| formatted_date |
+----------------+
| July 23, 2025  |
+----------------+
1 row in set (0.002 sec)

MariaDB [case_study]> SELECT
    ->   project_name,
    ->   CASE
    ->     WHEN end_date IS NULL THEN 'Ongoing'
    ->     ELSE 'Ended'
    ->   END AS status
    -> FROM projects;
+---------------------------+---------+
| project_name              | status  |
+---------------------------+---------+
| HR Revamp                 | Ended   |
| Finance Automation        | Ended   |
| IT Infrastructure Upgrade | Ongoing |
| Marketing Blitz 2025      | Ended   |
| Legal Compliance          | Ended   |
| Customer Portal           | Ended   |
| Sales Booster             | Ended   |
| R&D Pilot                 | Ongoing |
| Procurement Tracker       | Ended   |
| Operations Streamline     | Ended   |
+---------------------------+---------+
10 rows in set (0.001 sec)
