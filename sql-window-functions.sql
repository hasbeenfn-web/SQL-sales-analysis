create  database salesdb

create table sales( 
	id int auto_increment primary key,
	product varchar(50),
	amount int
);

insert into sales (product, amount) values
('Laptop', 50000),
('Mobile', 20000),
('Tablet', 20000),
('Headphones', 5000),
('Monitor', 15000);

select id,product,amount,row_number() over(order by amount desc)as row_num from sales;

select id,product,amount,rank() over(order by amount desc)as rank_num from sales;

select id,product,amount,dense_rank() over(order by amount desc)as dr from sales;

select id,product,amount,sum(amount) over(order by amount desc)as running_total from sales;

with avg_sales as ( select avg(amount) as avg_amt from sales )
select s.* from sales s,avg_sales a where s.amount > a.avg_amt;
