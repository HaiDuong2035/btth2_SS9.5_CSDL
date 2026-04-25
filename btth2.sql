create database btth2;
use btth2;
create table customers (
	id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(12) not null,
    address varchar(200) not null,
    customer_type enum('Normal', 'VIP')
);
create table products (
	id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(100) not null,
    price decimal(10, 2) not null check(price >= 0),
    stock int not null check(stock >= 0)
);
create table orders (
	id int primary key auto_increment,
    customer_id int,
    foreign key (customer_id) references customers (id),
    order_date date default(current_date()),
    status enum('completed', 'cancelled')
);
create table order_details (
	id int primary key auto_increment,
    order_id int,
    foreign key (order_id) references orders (id),
    product_id int,
    foreign key (product_id) references products (id),
    quantity int not null check(quantity > 0),
    total_price decimal(10, 2) not null check(total_price >= 0),
    unique (order_id, product_id)
);
insert customers (full_name, phone, address, customer_type) values
('Nguyen Van A', '0111111111', 'Hanoi', 'Normal'),
('Vu Hoang B', '0222222222', 'Hanoi', 'Normal'),
('Nguyen Thi C', '0333333333', 'Ho Chi Minh', 'Normal'),
('Nguyen Duc D', '0444444444', 'Ho Chi Minh', 'VIP'),
('Hoang Thi E', '0555555555', 'Hanoi', 'VIP'),
('Tran Van F', '0666666666', 'Ho Chi Minh', 'Normal'),
('Nguyen Thi G', '0777777777', 'Ho Chi Minh', 'Normal');
insert products (product_name, category, price, stock) values
('Cola', 'Nuoc giai khat', 10000, 9),
('Dorito', 'Snack', 30000, 8),
('Oishi', 'Snack', 5000, 7),
('Pesi', 'Nuoc giai khat', 10000, 6),
('Flesh Potato', 'Snack', 20000, 5),
('Mirida', 'Nuoc giai khat', 10000, 4),
('Hao Hao', 'Mi an lien', 3000, 3),
('Omachi', 'Mi an lien', 5000, 2),
('Monster', 'Nuoc giai khat', 30000, 1),
('3 Mien', 'Mi an lien', 4000, 0);
insert orders (customer_id, order_date, status) value
(1, '2000-01-01', 'completed'),
(2, '2000-01-02', 'completed'),
(3, '2000-01-03', 'cancelled'),
(4, '2000-01-04', 'completed'),
(5, '2000-01-05', 'completed');
insert order_details (order_id, product_id, quantity, total_price) values
(1, 1, 1, 10000),
(1, 2, 2, 60000),
(1, 3, 3, 15000),
(2, 2, 1, 30000),
(2, 1, 2, 20000),
(2, 4, 3, 30000),
(3, 1, 1, 10000),
(3, 5, 2, 40000),
(3, 6, 3, 30000),
(4, 1, 1, 10000),
(4, 7, 2, 6000),
(5, 8, 1, 5000);

select product_name, category, price, stock
from products
where category = 'Nuoc giai khat' and (price between 10000 and 50000);

select full_name, phone, address, customer_type
from customers
where full_name like 'Nguyen%' or address = 'Hanoi';

select o.id, order_date, status, full_name
from orders o
inner join customers c on c.id = o.customer_id
order by order_date asc;

-- Gia su khach hang day co id la 1
select full_name, order_date, product_name, quantity, total_price
from order_details od
inner join orders o on od.order_id = o.id
inner join products p on od.product_id = p.id
inner join customers c on o.customer_id = c.id
where c.id = 1;

select id, full_name, phone, address, customer_type
from customers
where id not in (
	select customer_id
    from orders
);