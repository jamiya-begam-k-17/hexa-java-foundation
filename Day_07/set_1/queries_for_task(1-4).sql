-- 1. display 
select s.shipment_id, c.customer_name, s.shipping_cost 
from shipments s 
inner join customers c
using (customer_id);

-- 2
select c.carrier_name, s.shipment_date, s.actual_delivery
from carriers c 
inner join shipments s
on c.carrier_id = s.carrier_id
where datediff(s.actual_delivery, s.expected_delivery) > 2;

-- 3
select h.hub_name, count(s.shipment_id)
from hubs h
left join shipments s
on h.hub_id = s.origin_hub_id
group by h.hub_id, h.hub_name;

-- 4
select c.carrier_name, s.shipment_id
from shipments s
right join carriers c
on c.carrier_id = s.carrier_id;

-- 5
select e1.employee_name as Employee, e2.employee_name as Supervisor
from employees e1
join employees e2
on e1.employee_id = e2.supervisor_id;

-- 6
select c.customer_name, s.shipment_id, s.shipping_cost, s.shipment_date, 
s.expected_delivery, s.actual_delivery
from customers c
left join shipments s
using (customer_id);

-- 7
select s.shipment_id, h1.hub_name as origin_hub, h2.hub_name as destination_hub
from shipments s
inner join hubs h1
on s.origin_hub_id = h1.hub_id
inner join hubs h2
on s.destination_hub_id = h2.hub_id
order by shipment_id;

-- 8
select s.shipment_id, e.employee_name, e.job_role
from shipments s
inner join employees e
using (employee_id)
order by shipment_id;


-- 9
select s.shipment_id, e.event_type, e.event_date, e.location
from shipments s
left join delivery_events e
using (shipment_id)
order by shipment_id;

-- 10
select c.customer_name, s.shipment_id, cr.carrier_name, 
h1.hub_name as origin_hub, h2.hub_name as destination_hub
from customers c
inner join shipments s
on c.customer_id = s.customer_id
inner join carriers cr
on cr.carrier_id = s.carrier_id
inner join hubs h1
on h1.hub_id = s.origin_hub_id
inner join hubs h2
on h2.hub_id = s.destination_hub_id
order by shipment_id;

-- Task 2

-- 1
select customer_name
from customers
where customer_id in (
	select customer_id
    from shipments 
    where destination_hub_id in (
		select hub_id 
        from hubs
        where city = "Delhi"
	)
);

-- 2
select customer_name 
from customers 
where customer_id not in (
	select customer_id
    from shipments
    );
    
-- 3
select c.customer_name
from customers c 
where exists (
	select customer_id 
    from shipments s
    where s.customer_id = c.customer_id
);

-- 4
select c.customer_name
from customers c
where not exists (
	select h.hub_id
    from hubs h
    where not exists (
		select s.shipment_id
        from shipments s
        where s.customer_id = c.customer_id
        and s.destination_hub_id = h.hub_id
	)
);

-- 5
select s.shipment_id, s.shipping_cost 
from shipments s 
where s. shipping_cost > any (
	select shipping_cost
    from shipments s1
    join carriers
    using (carrier_id)
    where carrier_name = 'FastTrack Logistics'
)
order by shipment_id;

-- 6
select s.shipment_id, s.shipping_cost
from shipments s
where s.shipping_cost > all (
	select shipping_cost 
    from shipments s1
    join carriers 
    using (carrier_id)
    where carrier_name = 'SpeedWay Cargo'
)
order by shipment_id;

-- 7
select c.carrier_name 
from carriers c
join shipments s
using (carrier_id)
where avg(datediff(actual_delivery, expected_delivery)) > (
	select datediff(actual_delivery, expected_delivery)
    from shipments 
);
-- 7
select c.carrier_name
from carriers c 
join shipments s using(carrier_id)
where s.actual_delivery is not null
group by c.carrier_id, c.carrier_name
having avg(datediff(s.actual_delivery, s.expected_delivery)) > (
	select avg(datediff(actual_delivery, expected_delivery))
	from shipments 
	where actual_delivery is not null
);

-- 8
select c.carrier_name
from carriers c
join shipments s using(carrier_id)
group by carrier_id, carrier_name
having avg(s.shipping_cost) > any (
	select avg(s1.shipping_cost)
    from shipments s1
    group by carrier_id
);


-- Task 3
-- 1
select distinct customer_name
from customers 
join shipments s
using (customer_id)
join hubs h
on s.destination_hub_id = h.hub_id
where h.city = 'Delhi'; 

-- 2
select distinct customer_name
from customers c
join shipments s
using (customer_id);

EXPLAIN ANALYZE
SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM shipments
    WHERE destination_hub_id IN (
        SELECT hub_id FROM hubs WHERE city = 'Delhi'
    )
);

EXPLAIN ANALYZE
SELECT DISTINCT customer_name
FROM customers
JOIN shipments USING (customer_id)
JOIN hubs h ON shipments.destination_hub_id = h.hub_id
WHERE h.city = 'Delhi';

-- Task 4
-- 1
select s.destination_hub_id, 
	   max(s.shipping_cost) as second_highest_cost
from shipments s
where shipping_cost < (
	select max(shipping_cost)
	from shipments s2)
group by destination_hub_id;