-- check null values
select *from raw
where order_date ='' or
customer_id ='' or
customer_name ='' or
product ='' or
category ='' or
quantity ='' or
price='' or
payment_mode ='' or
city ='' ;

-- fill category of product as per given data
update raw
set category="Accessories"
where product="bag";

-- fix negative value
update raw 
set quantity =abs(quantity)
where quantity like '-%';


-- fix date formate
alter table raw
add column real_date date;

update raw
set real_date=str_to_date(order_date,'%Y-%m-%d')
where order_date regexp'[0-9]{4}-[0-9]{2}-[0-9]{2}$';

update raw
set real_date=str_to_date(order_date,'%Y/%m/%d')
where order_date regexp'[0-9]{4}/[0-9]{2}/[0-9]{2}$';

update raw
set real_date=str_to_date(order_date,'%d/%m/%Y')
where order_date regexp'[0-9]{2}/[0-9]{2}/[0-9]{4}$';

update raw
set real_date=str_to_date(order_date,'%d-%m-%Y')
where order_date regexp'[0-9]{2}-[0-9]{2}-[0-9]{4}$';

update raw
set order_date ="null"
where order_date ='';

alter table raw
drop order_date;
alter table raw
modify real_date date;

-- fix duplicates
select  customer_name,count(*) as c
from raw
group by customer_name
having count(*)>1;

select customer_id, order_id,real_date,customer_name ,quantity,product,price from raw
where  customer_name="Riya" or 
customer_name="Aman";

DELETE FROM raw
WHERE order_id IN (
    SELECT order_id
    FROM (
        SELECT order_id,
               ROW_NUMBER() OVER (
                   PARTITION BY real_date, customer_id, product, price, quantity, payment_mode, city
                   ORDER BY order_id
               ) AS rn
        FROM raw
    ) t
    WHERE rn > 1
);

-- fix null price row as per given data
update raw
set price = (quantity*25)
where product="notebook";

update raw
set price=(quantity*700)
where product="keyboard";

update raw
set price = "65000"
where order_id=104;

-- fix null customer_id
update raw
set customer_id = "COO3"
where customer_id="";

-- fix null city values
update raw
set city="unknown"
where city="";

-- fix wrong format
update raw
set customer_id="C003"
where customer_id="COO3";
