-- task 1
-- 1
select 
	p.product_name, 
	s.total_sold,
	r.total_returned,
	(r.total_returned / s.total_sold) * 100 as return_rate
from products p
join (
	select product_id, sum(quantity) as total_sold
    from sales
    group by product_id
) s using (product_id)
join (
	select product_id, sum(quantity) as total_returned
    from returns
    group by product_id
) r using (product_id)
where (r.total_returned / s.total_sold) * 100 > 10;

-- 2
select c.customer_name
from returns r
join customers c using(customer_id)
left join refunds f using (return_id)
where f.refund_id is null;

-- 3
select s.store_name, 
sum(f.refund_amount) as total_refund
from stores s 
join returns using (store_id)
join refunds f using (return_id)
group by store_id, store_name
order by total_refund desc
limit 1;

-- 4
select e1.employee_name as Employee,
	   e2.employee_name as Manager
from employees e1
join employees e2 
on e1.manager_id = e2.employee_id;

-- 5
select c.customer_name, ta.total_amount
from customers c
join (
	select customer_id, sum(refund_amount) as total_amount
    from refunds f 
    group by customer_id
    ) as ta
on c.customer_id = ta.customer_id
where ta.total_amount > (
	select avg(refund_amount)
    from refunds 
) ;

-- 6
SELECT 
    p.product_id,
    p.product_name
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM returns r
    WHERE r.product_id = p.product_id
);

-- 7
WITH store_refunds AS (
    SELECT s.store_id, s.store_name, s.region_id,
        COALESCE(SUM(f.refund_amount), 0) AS total_refund
    FROM stores s
    LEFT JOIN returns r USING (store_id)
    LEFT JOIN refunds f USING (return_id)
    GROUP BY s.store_id, s.store_name, s.region_id
), regional_average AS (
    SELECT  region_id, AVG(total_refund) AS avg_refund
    FROM store_refunds
    GROUP BY region_id
) SELECT 
    sr.store_name, rg.region_name, sr.total_refund, ra.avg_refund
FROM store_refunds sr
JOIN regional_average ra USING (region_id)
JOIN regions rg USING (region_id)
WHERE sr.total_refund > ra.avg_refund;

-- 8
WITH product_sales AS (
    SELECT 
        s.store_id, st.store_name, p.product_name,
        SUM(s.quantity) AS total_sold
    FROM sales s
    JOIN stores st USING (store_id)
    JOIN products p USING (product_id)
    GROUP BY s.store_id, st.store_name, p.product_id, p.product_name
),
ranked_sales AS (
    SELECT *, RANK() OVER (
            PARTITION BY store_id
            ORDER BY total_sold DESC
        ) AS sales_rank
    FROM product_sales
) SELECT 
    store_name, product_name, total_sold
FROM ranked_sales
WHERE sales_rank = 1;

-- 9
WITH store_sales AS (
    SELECT store_id,
        SUM(quantity * price) AS total_sales
    FROM sales
    JOIN products USING (product_id)
    GROUP BY store_id
),
store_refunds AS (
    SELECT r.store_id,
        SUM(f.refund_amount) AS total_refund
    FROM returns r
    JOIN refunds f USING (return_id)
    GROUP BY r.store_id
)
SELECT 
    s.store_name,
    COALESCE(ss.total_sales, 0) AS total_sales,
    COALESCE(sr.total_refund, 0) AS total_refund,
    ROUND(
        COALESCE(sr.total_refund, 0) /
        NULLIF(ss.total_sales, 0) * 100,
        2
    ) AS refund_percentage
FROM stores s
LEFT JOIN store_sales ss USING (store_id)
LEFT JOIN store_refunds sr USING (store_id);

-- 10
SELECT 
    c.customer_id,
    c.customer_name,
    SUM(r.quantity) AS total_returned
FROM customers c
JOIN returns r USING (customer_id)
GROUP BY c.customer_id, c.customer_name
HAVING SUM(r.quantity) > (
    SELECT AVG(customer_return_quantity)
    FROM (
        SELECT 
            customer_id,
            SUM(quantity) AS customer_return_quantity
        FROM returns
        GROUP BY customer_id
    ) AS customer_totals
);

-- task 2
SELECT customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM refunds
);

SELECT c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM refunds f
    WHERE f.customer_id = c.customer_id
);

-- task 3
-- using any
WITH store_refunds AS (
    SELECT
        s.store_id,
        s.store_name,
        s.region_id,
        COALESCE(SUM(f.refund_amount), 0) AS total_refund
    FROM stores s
    LEFT JOIN returns r USING (store_id)
    LEFT JOIN refunds f USING (return_id)
    GROUP BY s.store_id, s.store_name, s.region_id
)
SELECT
    sr.store_name,
    sr.total_refund
FROM store_refunds sr
WHERE sr.total_refund > ANY (
    SELECT other.total_refund
    FROM store_refunds other
    WHERE other.region_id = sr.region_id
      AND other.store_id <> sr.store_id
);

WITH store_refunds AS (
    SELECT
        s.store_id,
        s.store_name,
        s.region_id,
        COALESCE(SUM(f.refund_amount), 0) AS total_refund
    FROM stores s
    LEFT JOIN returns r USING (store_id)
    LEFT JOIN refunds f USING (return_id)
    GROUP BY s.store_id, s.store_name, s.region_id
)
SELECT
    sr.store_name,
    sr.total_refund
FROM store_refunds sr
WHERE sr.total_refund > ALL (
    SELECT other.total_refund
    FROM store_refunds other
    WHERE other.region_id = sr.region_id
      AND other.store_id <> sr.store_id
);

-- task 4
SELECT
    c.customer_name,
    SUM(f.refund_amount) AS total_refund
FROM customers c
JOIN refunds f USING (customer_id)
GROUP BY c.customer_id, c.customer_name
HAVING SUM(f.refund_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT
            customer_id,
            SUM(refund_amount) AS customer_total
        FROM refunds
        GROUP BY customer_id
    ) AS customer_refunds
);

SELECT
    p.product_name,
    SUM(r.quantity) AS total_returned
FROM products p
JOIN returns r USING (product_id)
GROUP BY p.product_id, p.product_name
HAVING SUM(r.quantity) > (
    SELECT AVG(product_quantity)
    FROM (
        SELECT
            product_id,
            SUM(quantity) AS product_quantity
        FROM returns
        GROUP BY product_id
    ) AS product_returns
);