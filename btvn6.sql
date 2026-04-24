create database store_management_db;

use store_management_db;
drop database store_management_db;

create table products(
	product_id varchar(10) primary key,
    product_name varchar(255) not null,
    product_size enum ('S', 'M', 'L ', 'XL') not null,
    product_price decimal(18,2) not null check(product_price > 0)
);SET SQL_SAFE_UPDATES = 0;

insert into products values
('P01', 'Áo sơ mi trắng', 'L', 250000  ),
('P02', 'Quần Jean xanh', 'M', 450000  ),
('P03', 'Áo thun Basic', 'XL', 150000  ),
('P04', 'Áo hoodie', 'L', 200000  );

-- truoc do da giam gia 10% cho tat ca san pham
update products
set product_price = product_price * 0.9;

-- cap nhat lai gia
update products
set product_price = product_price * 1.1;

-- cap nhat gia cua P02
update products
set product_price = 400000
where product_id = 'P02';


delete from products
where product_id = 'P03';
-- xem san pham
select * from products;
select product_name, product_size from products;
select product_name, product_size, product_price from products
where product_price > 300000;