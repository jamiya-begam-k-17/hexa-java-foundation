-- SET 3: TELECOM USAGE AND BILLING
-- reports.sql

USE telecom_billing;

-- TASK 1.1: Total call minutes per plan
SELECT p.plan_name,
       SUM(c.duration_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s ON p.plan_id = s.plan_id
JOIN call_records c ON s.subscriber_id = c.subscriber_id
GROUP BY p.plan_id, p.plan_name;

-- TASK 1.2: Subscribers exceeding data limit
SELECT s.subscriber_id, s.subscriber_name,
       p.plan_name, p.data_limit_gb,
       SUM(u.data_used_gb) AS total_data_used
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
JOIN usage_records u ON s.subscriber_id = u.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name,
         p.plan_name, p.data_limit_gb
HAVING SUM(u.data_used_gb) > p.data_limit_gb;

-- TASK 1.3: Month-wise revenue
SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS revenue_month,
       SUM(amount) AS monthly_revenue
FROM invoices
WHERE payment_status = 'Paid'
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY revenue_month;

-- TASK 1.4: Invoices overdue by more than 15 days
SELECT invoice_id, invoice_number, subscriber_id,
       due_date,
       DATEDIFF(CURDATE(), due_date) AS overdue_days
FROM invoices
WHERE payment_status = 'Unpaid'
AND DATEDIFF(CURDATE(), due_date) > 15;

-- TASK 1.5: Subscribers with no usage
SELECT s.subscriber_id, s.subscriber_name
FROM subscribers s
LEFT JOIN usage_records u
ON s.subscriber_id = u.subscriber_id
LEFT JOIN call_records c
ON s.subscriber_id = c.subscriber_id
WHERE u.usage_id IS NULL
AND c.call_id IS NULL;

-- TASK 1.6: ARPU by circle
SELECT s.circle,
       SUM(i.amount) / COUNT(DISTINCT s.subscriber_id) AS ARPU
FROM subscribers s
JOIN invoices i ON s.subscriber_id = i.subscriber_id
WHERE i.payment_status = 'Paid'
GROUP BY s.circle;

-- TASK 1.7: Plan popularity
SELECT p.plan_name,
       COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC;

-- TASK 1.8: Top 10 data consumers
SELECT s.subscriber_id, s.subscriber_name,
       SUM(u.data_used_gb) AS total_data_used
FROM subscribers s
JOIN usage_records u ON s.subscriber_id = u.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used DESC
LIMIT 10;

-- TASK 2: String and date functions
SELECT invoice_id,
       CONCAT('INV-', SUBSTRING(invoice_number, 1, 6)) AS formatted_invoice_number,
       due_date,
       DATEDIFF(CURDATE(), due_date) AS days_difference,
       CASE
           WHEN payment_status = 'Paid' THEN 'Paid'
           WHEN CURDATE() > due_date THEN 'Overdue'
           WHEN CURDATE() = due_date THEN 'Due Today'
           ELSE 'Pending'
       END AS due_date_status,
       DATE_ADD(due_date, INTERVAL 15 DAY) AS grace_period_end
FROM invoices;

-- TASK 3: Demonstrating NULL in SUM and AVG
SELECT s.subscriber_id, s.subscriber_name,
       SUM(u.data_used_gb) AS sum_without_null_handling,
       AVG(u.data_used_gb) AS avg_without_null_handling,
       SUM(IFNULL(u.data_used_gb, 0)) AS sum_with_ifnull,
       AVG(COALESCE(u.data_used_gb, 0)) AS avg_with_coalesce
FROM subscribers s
LEFT JOIN usage_records u ON s.subscriber_id = u.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name;

-- TASK 4: Revenue per plan and circle
SELECT p.plan_name, s.circle,
       SUM(i.amount) AS total_revenue
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
JOIN invoices i ON s.subscriber_id = i.subscriber_id
WHERE i.payment_status = 'Paid'
GROUP BY p.plan_id, p.plan_name, s.circle
ORDER BY p.plan_name, s.circle;
