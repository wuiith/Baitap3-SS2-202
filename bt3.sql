create database ss2_bt3_dtb;
use ss2_bt3_dtb;

create table customer (
	customerId int primary key auto_increment,
    fullName varchar(100) not null
);

create table orders (
	orderId int primary key auto_increment,
    order_day datetime default current_timestamp,
    total_money decimal(10,2) not null,
    id_customer int not null,
    foreign key (id_customer) references customer(customerId)
);