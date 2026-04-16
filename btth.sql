create database books; 
use books ; 

create table BOOK(
	id_book int primary key , 
    name_book varchar(200) not null , 
    quantity int not null  check(quantity>=0), 
    price_rent decimal(10,2) default 500 
); 
alter table BOOK
add  NgayNhap datetime not null ;

create table BORROW_BOOKS (
	id_borrow int primary key , 
    id_book int , 
    date_borrow datetime not null ,
    foreign key (id_book) references BOOK(id_book) 
);

