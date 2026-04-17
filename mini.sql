create database ShopManager;
use ShopManager;

create table  Categories (
	category_id int primary key auto_increment ,
    category_name varchar(100) not null  
    
);

create table Products(
	product_id int primary key auto_increment,
    product_name varchar(100) not null,
    price decimal(10,0) ,
    stock varchar(100), 
    category_id int ,
    foreign key (category_id) references Categories(category_id)
);

insert into Products (product_id , product_name, price, stock, category_id)
value 	(1, 'iPhone 15', '25,000,000', 10, 1),
		(2, 'Samsung S23', '20,000,000', 5, 1),
        (3, 'Áo sơ mi nam', '500,000', 50, 2),
        (4, 'Giày thể thao', '1,200,000', 20, 2);
        
        
update product 
set price =  '26,000,000'
where product_id = 1;


SET SQL_SAFE_UPDATES = 0;
update product
set stock = stock + 10;


delete  from product 
where product_id ='4.'; 

delete from product
where price < 1000000;

select product_id, product_name, price,stock, category_id
from Products
where stock < 15
and price > '1,000,000'
and price < '25,000,000'
and product_name ='iPhone 15'
and stock > 0 