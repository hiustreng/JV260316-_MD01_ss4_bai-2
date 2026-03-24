-- tạo bảng products
create table products(
                         id serial primary key ,
                         name varchar(50),
                         category varchar(50),
                         pcice decimal(10,2),
                         stock int
);
insert into products
values (1,'LapTop Dell','Electronics',1500.00,5),
       (2,'Chuột Logitech','Electronics',25.50,50),
       (3,'Bàn Phím Razeer','Electronics',120.00,20),
       (4,'Tủ Lạnh LG','Home Appliances',800.00,3),
       (5,'Máy Giặt Samsung','Home Appliances',600.00,2);

--1 Thêm sản phẩm mới: 'Điều hòa Panasonic', category 'Home Appliances', giá 400.00, stock 10
insert into products
values (6,'Điều hòa Panasonnic','Homa Appliances',400.00,10);
--2 Cập nhật stock của 'Laptop Dell' thành 7
update products
set stock = 7
where id = 1;
--3 Xóa các sản phẩm có stock bằng 0 (nếu có)
delete
from products p
where stock = 0;
--4 Liệt kê tất cả sản phẩm theo giá tăng dần
select id,name,pcice
from products p
order by p.pcice ASC ;
--5 Liệt kê danh mục duy nhất của các sản phẩm (DISTINCT)
select distinct p.category
from products p ;
--6 Liệt kê sản phẩm có giá từ 100 đến 1000
select distinct id,name,pcice
from products p
where p.pcice between 100 and 1000;
--7 Liệt kê các sản phẩm có tên chứa từ 'LG' hoặc 'Samsung' (sử dụng LIKE/ILIKE)
select  p.id,p.name
from products p
where p.name like '%LG%'
    or p.name like '%Samsung%' ;
--8 Hiển thị 2 sản phẩm đầu tiên theo giá giảm dần, hoặc lấy sản phẩm thứ 2 đến thứ 3 bằng LIMIT và OFFSET
select id,name,pcice
from products p
order by p.pcice DESC
limit 3 offset 1;