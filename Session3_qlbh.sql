create  database LibraryDB;
create schema sales;

create table sales.Products(
    product_id serial primary key ,
    product_name varchar(50) not null ,
    price numeric(10,2) not null ,
    stock_quantity int
);

create table sales.Orders(
    order_id serial primary key ,
    order_date date default current_date ,

);

create table sales.OrderDetails(
    order_detail_id serial primary key ,
    quantity int,
    order_id int,
    product_id int,
    foreign key (order_id) references sales.Orders(order_id),
    foreign key (product_id) references sales.Products(product_id)
);

