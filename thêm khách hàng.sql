CREATE DATABASE ThemKhachHang;
USE ThemKhachHang;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255) NOT NULL
);
delimiter //
create procedure insert_customer(
in in_customer_name varchar(50),
in in_email varchar (100),
in in_phone varchar (15),
in in_address varchar (255)
)
begin
insert into customers(customer_name,email,phone,address) values
                      (in_customer_name,in_email,in_phone,in_address);
select 'Thêm mới khách hàng thành công'as message ;                      
end //
delimiter ;
call insert_customer (
     'Phạm Minh Tuấn', 
    'tuan.pham@gmail.com', 
    '0912345999', 
    '45 Cầu Giấy, Hà Nội'
    );
    select * from customers;
    