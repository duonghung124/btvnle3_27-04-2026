create database Book_Worm;
use Book_Worm;

create table authors(
	id int primary key auto_increment,
    full_Name varchar(50) not null,
    birth_year date,
    nationality varchar(20)
);

create table books(
	bookId int primary key auto_increment,
    book_Name varchar(50) not null,
    category varchar (50),
    author_id int,
    price decimal(10,2) not null default 0 check (price >= 0),
    publish_year date,
    foreign key (author_id) references authors(id)
);

create table customers(
	id int primary key auto_increment,
    full_name varchar (50) not null,
    email varchar(50) unique,
    phone varchar(11) unique,
    registration_date date default (current_date)
);

insert into authors (full_name, birth_year, nationality)
values
('Nguyễn Nhật Ánh', '1955-01-01', 'Việt Nam'),
('harry kane', '1890-05-01', 'Anh'),
('do nam tram', '1888-09-12', 'Mỹ');

insert into books (book_name, category, author_id, price, publish_year)
values
('Mắt Biếc', 'Văn học', 1, 120000, '1990-01-01'),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 90000, '2008-01-01'),
('Án mạng trên chuyến tàu tốc hành phương Đông', 'Trinh thám', 2, 150000, '1934-01-01'),
('Vụ án bí ẩn ở Styles', 'Trinh thám', 2, 130000, '1920-01-01'),
('Đắc nhân tâm', 'Kỹ năng', 3, 110000, '1936-01-01'),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 100000, '1948-01-01'),
('Học cách giao tiếp', 'Kỹ năng', 3, 95000, '1950-01-01'),
('Thám tử Hercule Poirot', 'Trinh thám', 2, 140000, '1935-01-01');

insert into customers (full_name, email, phone)
values
('Nguyễn Văn A', 'a@gmail.com', '0900000001'),
('Trần Thị B', 'b@gmail.com', '0900000002'),
('Lê Văn C', 'c@gmail.com', '0900000003'),
('Phạm Thị D', 'd@gmail.com', '0900000004'),
('Hoàng Văn E', 'e@gmail.com', '0900000005');


-- insert into customers( full_name, email, phone)
-- values
-- ('Nguyễn Văn F', 'a@gmail.com', '0900000099');

-- câu lệnh trên lỗi vì email bị trùng di đã thiết lập unique nên nó ko cho trùng

select * from books
where category = 'Trinh thám' and price < 100000;

select * from customers 
where email like '%@gmail.com';

select * from books
order by price desc limit 3;

update books 
set price = price * 0.9
where publish_year < 2020;