 CREATE DATABASE HACKATHON09 ;
 USE HACKATHON09;
 
 -- bang danh muc
 CREATE table category (
   category_id varchar(10) primary key,
   category_name varchar (100) unique not null ,
   descriptions text not null
 );
 
 -- bang san pham
CREATE table product (
 Product_id varchar (10) primary key ,
 Product_name varchar(150) not null ,
 Price decimal (10,2) check(price >=0) not null,
 statuss varchar(50) not null,
 category_id varchar(10) not null,
 foreign key(category_id) references category(category_id)
);
-- bang don hang
CREATE table Orders (
 order_id int primary key auto_increment,
 order_date datetime not null,
 tolal_amount decimal(15,2) check (tolal_amount>=0) not null,
 customer_name varchar(100) not null 
);

--  bang chi tiet don hang 
CREATE table  Order_detail (
detail_id int primary key auto_increment,
order_id int not null,
foreign key(order_id) references Orders (order_id),
product_id varchar(10) not null,
quantity int not null ,
subtotal decimal(12,2) check (subtotal >=0),
foreign key (product_id) references product (product_id)

);

insert into category (category_id , category_name , descriptions)
value 
('C01' , 'Coffee' , 'All types of coffee beans and brews' ),
('C02' , 'Tea & Fruit' , 'Fresh fruit juices and tea' ),
('C03' , 'Bakery' , 'Cakes and pastries' );


insert into product ( product_id , product_name , price , statuss , category_id )
value
('P001' , 'Espresso' , '35000.00' , 'Available' ,'C01'),
('P002' , 'Matcha Latte' , '45000.00' , 'Available' ,'C02'),
('P003' , 'Tiramisu' , '55000.00' , 'Available' ,'C01'),
('P004' , 'Cold Brew' , '50000.00' , 'Out of Stock' ,'C02'),
('P005' , 'Croissant' , '30000.00' , 'Available' ,'C03');


insert into Orders (order_id , order_date , tolal_amount , customer_name)
value 
(1, '2025-01-01 08:30:00' , '80000.00' , 'Mr. An' ),
(2, '2025-01-01 09:15:00' , '45000.00' , 'Ms. Hoa' ),
(3, '2025-01-02 14:00:00' , '140000.00' , 'Mr. Binh' ),
(4 ,'2025-01-03 10:00:00' , '35000.00' , 'Anonymous' ),
(5 ,'2025-01-03 11:20:00' , '90000.00' , 'Ms. Lan' );

insert into Order_detail (detail_id, order_id, product_id, quantity, subtotal)
value 
(1, 1, 'P001', 1 , '35000.00'),
(2, 1, 'P002', 1 , '50000.00'),
(3, 3, 'P004', 3 , '135000.00'),
(4, 3, 'P001', 2 , '70000.00'),
(5, 5, 'P003', 2 , '110000.00');
select * from Order_detail  ;
select * from orders ;
select * from product ;
select * from category ;
update Product 
set statuss = 'Available'
where product_name = 'Cold Brew';

update product 
set price = price * 1.1
where category_id ='C03';

delete  from order_detail
where quantity = 0 or subtotal < '50000';

select product_id, product_name, price
from Product
where price >= '40000' AND  statuss = 'Available';

select product_name, price
from Product
order by price desc;

select order_id , order_date , tolal_amount , customer_name
from orders 
order by order_date desc
limit 3 ;

select product_id , product_name , price , statuss , category_id
from product 
limit 3 
offset 2;

select order_id, order_date, customer_name 
from Orders 
where customer_name like 'M%';