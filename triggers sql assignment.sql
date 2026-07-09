create database Orders;
use Orders;
create table order_details(
order_id int primary key,
product varchar(20),
product_qty int,
unit_price float,
total_price float
);
select * from order_details;
insert into order_details values (1,'Sugar',5,50,250),(2,'Lays',10,10,100),(3,'Chocolate',20,10,200),(4,'Waterbottle',2,130,260);

create table order_backup(
ord_id int primary key,
ord_product varchar(20),
product_qt float,
unit_prc float,
tot_price float,
trigger_type varchar(20)
);
drop table if exists order_backup;

#insert 
delimiter $$
create trigger insert_trigger
after insert on
order_details
for each row 
begin 
insert into order_backup values(new.order_id,new.product,new.product_qty,new.unit_price,new.total_price,'Insert');
end $$
delimiter ;
drop trigger if exists insert_trigger;

select * from order_backup;
insert into order_details (order_id,product,product_qty,unit_price,total_price)values(5,'Shoe',3,600,1800);
select * from order_details;
desc order_details;

#after update

delimiter $$
create trigger after_update
after update on
order_details
for each row 
begin 
insert into order_backup values(new.order_id,new.product,new.product_qty,new.unit_price,new.total_price,'After Update');
end $$
delimiter ;
drop trigger if exists after_update;
set sql_safe_updates = 0;
update order_details set product= 'Saop' where product_qty = 5;
select * from order_details;
select * from order_backup;
show triggers from Orders;


