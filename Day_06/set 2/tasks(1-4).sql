USE insurance_db;

-- POLICIES EXPIRING IN THE NEXT 30 DAYS
SELECT
    policy_id,
    CONCAT('****', SUBSTRING(policy_number, -4)) AS masked_policy_number,
    expiry_date,
    DATEDIFF(expiry_date, CURDATE()) AS days_remaining
FROM policies
WHERE expiry_date BETWEEN CURDATE()
AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
AND policy_status = 'ACTIVE'
ORDER BY expiry_date;


-- PREMIUM PER PRODUCT
SELECT
    pr.product_name,
    ROUND(SUM(pm.premium_amount), 2) AS total_premium
FROM products pr
INNER JOIN policies p
    ON pr.product_id = p.product_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium DESC;


-- CUSTOMERS WITH MORE THAN ONE ACTIVE POLICY
SELECT
    c.customer_id,
    UPPER(c.customer_name) AS customer_name,
    COUNT(p.policy_id) AS active_policy_count
FROM customers c
INNER JOIN policies p
    ON c.customer_id = p.customer_id
WHERE p.policy_status = 'ACTIVE'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1;


-- CLAIM RATIO PER PRODUCT
SELECT
    pr.product_name,
    ROUND(SUM(cl.claim_amount), 2) AS total_claims,
    ROUND(SUM(pm.premium_amount), 2) AS total_premium,
    ROUND(
        SUM(cl.claim_amount) * 100 /
        NULLIF(SUM(pm.premium_amount), 0),
        2
    ) AS claim_ratio_percent
FROM products pr
INNER JOIN policies p
    ON pr.product_id = p.product_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
GROUP BY pr.product_id, pr.product_name;


-- POLICIES WITHOUT CLAIMS
SELECT
    p.policy_id,
    CONCAT('****', SUBSTRING(p.policy_number, -4))
        AS masked_policy_number,
    c.customer_name,
    pr.product_name,
    p.policy_status
FROM policies p
INNER JOIN customers c
    ON p.customer_id = c.customer_id
INNER JOIN products pr
    ON p.product_id = pr.product_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;


-- AVERAGE PREMIUM BY AGE BAND
SELECT
    age_bands.age_band,
    ROUND(AVG(pm.premium_amount), 2) AS average_premium
FROM customers c
CROSS JOIN (
    SELECT 'Below 30' AS age_band, 0 AS min_age, 29 AS max_age
    UNION ALL
    SELECT '30-44', 30, 44
    UNION ALL
    SELECT '45-59', 45, 59
    UNION ALL
    SELECT '60 and above', 60, 120
) AS age_bands
INNER JOIN policies p
    ON c.customer_id = p.customer_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
WHERE TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE())
      BETWEEN age_bands.min_age AND age_bands.max_age
GROUP BY age_bands.age_band, age_bands.min_age
ORDER BY age_bands.min_age;


-- MONTHLY NEW POLICIES
SELECT
    DATE_FORMAT(start_date, '%Y-%m') AS policy_month,
    COUNT(*) AS new_policy_count
FROM policies
GROUP BY DATE_FORMAT(start_date, '%Y-%m')
ORDER BY policy_month;


-- TOP 5 AGENTS BY PREMIUM
SELECT
    a.agent_id,
    UPPER(a.agent_name) AS agent_name,
    ROUND(SUM(pm.premium_amount), 2) AS total_premium
FROM agents a
INNER JOIN policies p
    ON a.agent_id = p.agent_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC
LIMIT 5;


-- PRODUCTS WITH CLAIM RATIO ABOVE 60%

SELECT
    pr.product_name,
    ROUND(
        SUM(cl.claim_amount) * 100 /
        NULLIF(SUM(pm.premium_amount), 0),
        2
    ) AS claim_ratio_percent
FROM products pr
INNER JOIN policies p
    ON pr.product_id = p.product_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
GROUP BY pr.product_id, pr.product_name
HAVING
    SUM(cl.claim_amount) * 100 /
    NULLIF(SUM(pm.premium_amount), 0) > 60;
    
SELECT
    policy_id,
    CONCAT('****', SUBSTRING(policy_number, -4)) AS masked_policy_number,
    expiry_date,
    DATE_ADD(CURDATE(), INTERVAL 30 DAY) AS next_30_days,
    DATEDIFF(expiry_date, CURDATE()) AS days_remaining
FROM policies
WHERE expiry_date BETWEEN CURDATE()
AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
AND policy_status = 'ACTIVE';

SELECT
    customer_id,
    customer_name,
    TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 30
            THEN 'Below 30'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 30 AND 44
            THEN '30-44'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 45 AND 59
            THEN '45-59'
        ELSE '60 and above'
    END AS age_band
FROM customers;

SELECT
    policy_id,
    policy_number,
    CONCAT('****', SUBSTRING(policy_number, -4))
        AS masked_policy_number
FROM policies;

SELECT
    pr.product_name,
    SUM(pm.premium_amount) AS total_premium,
    SUM(cl.claim_amount) AS total_claims,
    ROUND(
        SUM(cl.claim_amount) * 100 /
        NULLIF(SUM(pm.premium_amount), 0),
        2
    ) AS claim_ratio_percent
FROM products pr
INNER JOIN policies p
    ON pr.product_id = p.product_id
INNER JOIN premiums pm
    ON p.policy_id = pm.policy_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
GROUP BY pr.product_id, pr.product_name
HAVING
    SUM(cl.claim_amount) * 100 /
    NULLIF(SUM(pm.premium_amount), 0) > 60;
    
SELECT
    c.customer_name,
    p.policy_number,
    p.policy_status
FROM customers c
INNER JOIN policies p
    ON c.customer_id = p.customer_id;
    
SELECT
    p.policy_id,
    p.policy_number,
    cl.claim_id
FROM policies p
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;

SELECT
    c.customer_name,
    TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) AS age,
    ab.age_band
FROM customers c
CROSS JOIN (
    SELECT 'Below 30' AS age_band, 0 AS min_age, 29 AS max_age
    UNION ALL
    SELECT '30-44', 30, 44
    UNION ALL
    SELECT '45-59', 45, 59
    UNION ALL
    SELECT '60 and above', 60, 120
) ab
WHERE TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE())
BETWEEN ab.min_age AND ab.max_age;