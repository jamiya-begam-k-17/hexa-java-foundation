use bank_loan_db;

-- Task 1
-- 1
select c.customer_name, l.loan_id, 
b.branch_name, l.loan_amount
from customers c
join loans l using (customer_id)
join branches b using (branch_id);

-- 2
select b.branch_name, l.loan_id, l.loan_amount
from branches b
left join loans l
using (branch_id); 

-- 3
select c.customer_name from
customers c
where customer_id not in (
	select customer_id
    from loans
);

-- 4
select c.customer_name, l.loan_id,
l.loan_amount, b.branch_name
from customers c
join loans l using (customer_id)
join branches b using (branch_id)
where l.loan_amount > 500000;

-- 5
select customer_name, 
count(distinct b.branch_id) as branch_count
from customers c
join loans l using (customer_id)
join branches b using (branch_id)
group by c.customer_id, customer_name
having count(distinct b.branch_id) > 1 ;

-- 6
select l.loan_id, c.customer_name as borrower,
g.guarantor_name 
from customers c
join loans l using (customer_id)
join loan_guarantors using (loan_id)
join guarantors g using (guarantor_id)
order by loan_id;

-- 7
select distinct c.customer_name, l.loan_id
from customers c
join loans l using (customer_id)
join guarantors g 
	on g.guarantor_name = c.customer_name
join loan_guarantors lg
	on lg.guarantor_id = g.guarantor_id
order by loan_id;

-- 8
select c.customer_name, l.loan_id,
l.total_installments, l.paid_installments,
(l.total_installments - l.paid_installments) as pending_installments
from customers c
join loans l using (customer_id)
where(l.total_installments - l.paid_installments) > 3;

DELETE FROM repayments
WHERE loan_id = 1012;
-- 9
select c.customer_id, c.customer_name
from customers c
join loans l using (customer_id)
left join repayments r using (loan_id)
where r.repayment_id is null;

-- 10
select branch_name, count(loan_id) as no_of_loans,
sum(loan_amount), avg(loan_amount)
from branches
left join loans using (branch_id)
group by branch_id, branch_name;

-- Task 2
-- 1 - Uncorrelated
select c.customer_name, ct.branch_id,
ct.total_exposure, ba.avg_exposure
from customers c join (
	select customer_id, branch_id,
    sum(loan_amount) as total_exposure
    from loans 
    group by customer_id, branch_id
) as ct using (customer_id)
join (
	select branch_id,
    avg(total_exposure) as avg_exposure
    from (
		select customer_id,
        branch_id,
        sum(loan_amount) as total_exposure
        from loans
        group by customer_id, branch_id
	) as temp
    group by branch_id
) as ba using (branch_id)
where ct.total_exposure > ba.avg_exposure;

-- correlated
SELECT
    c.customer_name,
    ct.branch_id,
    ct.total_exposure
FROM customers c

JOIN (
    SELECT
        customer_id,
        branch_id,
        SUM(loan_amount) AS total_exposure
    FROM loans
    GROUP BY customer_id, branch_id
) ct USING (customer_id)

JOIN (
    SELECT
        branch_id,
        AVG(total_exposure) AS avg_exposure
    FROM (
        SELECT
            customer_id,
            branch_id,
            SUM(loan_amount) AS total_exposure
        FROM loans
        GROUP BY customer_id, branch_id
    ) t
    GROUP BY branch_id
) ba USING (branch_id)

WHERE ct.total_exposure > ba.avg_exposure;

-- Task 3
select c.customer_id, c.customer_name
from customers c 
where exists (
	select 1
    from loans l
    where l.customer_id = c.customer_id
)
and not exists (
	select 1
    from loans l
    join repayments r
    on l.loan_id = r.loan_id
    where l.customer_id = c.customer_id
    and r.repayment_date between
		date_sub(curdate(), interval 60 day)
        and curdate()
);

-- task 4

select b.branch_name, temp.max_loan_amount
from branches b
join (
	select branch_id, max(loan_amount) as max_loan_amount
	from loans 
	group by branch_id
)as temp using (branch_id)
where temp.max_loan_amount > (
	select avg(max_loan_amount)
    from (
		select max(loan_amount) as max_loan_amount
        from loans 
        group by branch_id
	) as avg_temp
);