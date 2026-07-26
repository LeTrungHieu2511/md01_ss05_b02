create table products(
	product_id serial primary key,
	product_name varchar(50) not null,
	category varchar(50) not null
);
create table orders(
	order_id int primary key,
	product_id int,
	quantity int not null,
	total_price float,
	foreign key(product_id) references products(product_id)
);
insert into products(product_name, category)
values	('Laptop Dell', 'Electronics'),
		('IPhone 15', 'Electronics'),
		('Bàn học gỗ', 'Furniture'),
		('Ghế xoay', 'Furniture');
insert into orders (order_id, product_id, quantity, total_price)
values	(101, 1, 2, 2200),
		(102, 2, 3, 3300),
		(103, 3, 5, 2500),
		(104, 4, 4, 1600),
		(105, 1, 1, 1100);

--1		
select 	p.product_name,
		sum(o.total_price) as total_revenue
from products as p 
join orders as o
on p.product_id=o.product_id
group by p.product_id,p.product_name
having	sum(o.total_price) = (
		select
			max(total_revenue)
		from (
			select sum(total_price) as total_revenue
			from orders
			group by product_id
		) as lon_nhat
);
--2
select 	p.category,
		sum(o.quantity) as total_quanyity,
		sum(o.total_price) as total_sales
from products as p
join orders as o
on p.product_id=o.product_id
group by p.category;




