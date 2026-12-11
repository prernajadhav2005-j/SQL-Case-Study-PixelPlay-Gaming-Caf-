create database Gaming_Cafe_DB;

use Gaming_Cafe_DB;

#Table1 : Customers
#Q1--Write the CREATE TABLE statement for customers. customer_id should auto-increment, full_name and signup_date must not be empty, and email must be unique.
create table customers(
    customer_id int auto_increment primary key,
    full_name varchar(30) not null,
    email varchar(30) unique,
    phone int,
    signup_date date not null
);

#Table2 : memberships
create table memberships(
    membership_id int primary key, 
    customer_id int ,
    tier varchar(30),
    monthly_fee int
);

alter table memberships modify membership_id int not null auto_increment;

#Table3 : stations
#Q2--Write the CREATE TABLE statement for stations. station_name must be unique, and console_type and hourly_rate must not be empty.
create table stations(
   station_id int primary key, 
   station_name varchar(30) unique, 
   console_type varchar(20) not null,
   hourly_rate int not null
);

alter table stations modify station_id int not null auto_increment;

#Table 4 : games
create table games(
   game_id int,
   title varchar(30), 
   genre varchar(20), 
   age_rating varchar(20)
);

alter table games modify game_id int primary key not null auto_increment;

#Table 5: bookings
#Q3--Write the CREATE TABLE statement for bookings. It must reference customers and stations using foreign keys.
create table bookings(
    booking_id int primary key auto_increment, 
    customer_id int, 
    station_id int,
    start_time int, 
    duration_minutes int,
    foreign key(customer_id) references customers(customer_id),
    foreign key(station_id) references stations(station_id)
);
alter table bookings modify start_time datetime;

#Table6 :snacks
create table snacks(
   snack_id int primary key, 
   snack_name varchar(30),
   price int 
);

alter table snacks modify snack_id int not null auto_increment;

#Table 7 :orders
#Q4--Write the CREATE TABLE statement for orders. It must reference customers and snacks using foreign keys.
create table orders(
   order_id int primary key not null auto_increment, 
   customer_id int,
   snack_id int,
   quantity int, 
   order_date date,
   foreign key(customer_id) references customers(customer_id),
   foreign key(snack_id) references snacks(snack_id)
);


-- CUSTOMERS
INSERT INTO customers (full_name, email, phone, signup_date) VALUES
('Aarav Sharma',  'aarav@mail.com',  '9811111111', '2024-01-15'),
('Priya Nair',    'priya@mail.com',  '9822222222', '2024-02-10'),
('Rahul Verma',   'rahul@mail.com',  '9833333333', '2024-02-28'),
('Sneha Iyer',    'sneha@mail.com',  '9844444444', '2024-03-05'),
('Karan Mehta',   'karan@mail.com',  NULL,         '2024-03-22');

alter table customers
modify phone varchar(15);

select * from customers;

-- MEMBERSHIPS
INSERT INTO memberships (customer_id, tier, monthly_fee) VALUES
(1, 'Gold',   999),
(2, 'Silver', 499),
(3, 'Gold',   999);

select * from memberships;

-- STATIONS
INSERT INTO stations (station_name, console_type, hourly_rate) VALUES
('Station A', 'PS5',   150),
('Station B', 'PS5',   150),
('Station C', 'Xbox',  120),
('Station D', 'PC',    200);

select * from stations;

-- GAMES
INSERT INTO games (title, genre, age_rating) VALUES
('FIFA 24',        'Sports',   'E'),
('God of War',     'Action',   'M'),
('Minecraft',      'Sandbox',  'E'),
('Spider-Man 2',   'Action',   'T');

select * from games;

-- BOOKINGS
INSERT INTO bookings (customer_id, station_id, start_time, duration_minutes) VALUES
(1, 1, '2024-06-01 10:00:00',  60),
(2, 3, '2024-06-01 11:00:00',  90),
(1, 2, '2024-06-02 14:00:00', 120),
(3, 4, '2024-06-02 16:00:00',  60),
(2, 1, '2024-06-03 09:00:00',  30);

select * from bookings;

-- SNACKS
INSERT INTO snacks (snack_name, price) VALUES
('Cola',         60),
('Nachos',      120),
('Popcorn',      80),
('Energy Drink',100);

select * from snacks;

-- ORDERS
INSERT INTO orders (customer_id, snack_id, quantity, order_date) VALUES
(1, 2, 2, '2024-06-01'),
(2, 1, 1, '2024-06-01'),
(1, 3, 1, '2024-06-02'),
(4, 1, 3, '2024-06-03');

select * from orders;

#Q5--The owner tries to insert two customers with the same email. Which constraint stops this, and why is that useful for a real business?
-- UNIQUE constraint because it helps to prevent duplicate emails & help to avoid confusion between two cutomers

#Q6--Add a new customer: Meera Joshi, meera@mail.com, phone 9855555555, signup date today.
insert into customers(full_name, email, phone, signup_date) 
values("Meera Joshi", "meera@mail.com","9855555555",'2026-12-10' );

#Q7--Add a new station: Station E, console Switch, hourly rate 100.
insert into stations(station_name, console_type, hourly_rate) values('Station E','switch',100);

#Q8--Karan Mehta just got a phone number 9866666666. Update his record.
update customers set phone = "9866666666" where full_name = "Karan Mehta";
select * from customers;

#Q9--The café is discontinuing Popcorn. Delete it from snacks. (Before deleting, think: does any order reference it?)
select * from orders
where snack_id = (select snack_id from snacks where snack_name = 'Popcorn');
-- yes in orders table order no3 reference to the popcorns ,so we cannot directly delete popcorn from snacks table

#update snacks table

alter table snacks
add column status varchar(20) default 'available';

update snacks
set status = 'discontinued'
where snack_name = 'Popcorn';

select * from snacks;

#Q10--Increase the hourly rate of all PS5 stations by 20.
update stations set hourly_rate = hourly_rate + 20 where console_type = "PS5";
select * from stations;

#Q11--List every customer's name with their membership tier. Include customers who don't have a membership (show NULL for tier).
select c.full_name,
       m.tier
from  customers c 
left join memberships m
on c.customer_id = m.customer_id;

#Q12--Show each booking's ID, customer's full name, station name, and duration — for bookings lasting more than 60 minutes.
select b.booking_id,
       c.full_name,
       s.station_name,
       b.duration_minutes
from bookings b inner join customers c on b.customer_id = c.customer_id
inner join stations s on b.station_id = s.station_id
where duration_minutes > 60;

#Q13-- List all Gold memberships with the customer's name and monthly fee.
select c.full_name,
       m.monthly_fee
from customers c inner join memberships m
on c.customer_id = m.customer_id
where tier = "Gold";

#Q14--Show every snack order: customer name, snack name, quantity, and order date.
select c.full_name,
       s.snack_name,
       o.quantity,
       o.order_date
from orders o inner join customers c on o.customer_id = c.customer_id
inner join snacks s on o.snack_id = s.snack_id;

#Q15--Calculate the total amount each customer spent on bookings (hourly_rate × duration_minutes / 60). 
--    show customer name and total, only for customers who booked at least once.

select c.full_name,
       sum(hourly_rate * duration_minutes / 60) as Total
from customers c inner join bookings b  on c.customer_id = b.customer_id
inner join stations s on s.station_id = b.station_id 
group by c.customer_id,c.full_name; 

select c.full_name,
       c.customer_id,
       sum(hourly_rate * duration_minutes / 60) over(partition by c.customer_id,c.full_name >= 1 ) as Total
from customers c inner join bookings b  on c.customer_id = b.customer_id
inner join stations s on s.station_id = b.station_id;


#Q16-- Which stations have never been booked? (Hint: LEFT JOIN + IS NULL.)

select s.station_name
from stations s left join bookings b 
on s.station_id = b.station_id where b.station_Id is null;

#Q17--List all customers and the snacks they ordered — customers who ordered nothing must still appear.
select c.full_name,
       s.snack_name
from orders o right join customers c on c.customer_id = o.customer_id
left join snacks s on s.snack_id = o.snack_id;

#Q18--For each booking, produce a line like: Aarav Sharma booked Station A on 2024-06-01. (Use CONCAT and DATE().)
select concat(c.full_name,"booked", s.station_name,"on",date(b.start_time)) as booking_details
from bookings b inner join customers c on b.customer_id = b.customer_id
inner join stations s on b.station_id = s.station_id;

#Q19--Show all customers who placed more than one snack order. (Join + GROUP BY + HAVING.)
select c.full_name,
       s.snack_id,
       s.snack_name,
       count(o.order_id) as Total_count
from customers c inner join orders o on c.customer_id = o.customer_id
inner join snacks s on s.snack_id = o.snack_id
group by c.full_name,s.snack_id
having count(o.order_id) > 1;

select c.full_name,
       s.snack_id,
       s.snack_name,
       count(o.order_id)  over(partition by o.order_id > 1) as Total_count
from customers c inner join orders o on c.customer_id = o.customer_id
inner join snacks s on s.snack_id = o.snack_id;


#Q20---Challenge: One report showing every customer name, their membership tier (if any), and how many bookings they've made (0 if none). (Hint: two LEFT JOINs + COUNT.)

select c.full_name,
       m.tier,
       b.booking_id,
       count(b.booking_id) as total_bookings
from customers c left join memberships m on c.customer_id = m.customer_id
left join bookings b on c.customer_id = b.customer_id
group by c.full_name,m.tier,b.booking_id;
       
select c.full_name,
       m.tier,
       b.booking_id,
       count(b.booking_id) over(partition by c.customer_id) as total_bookings
from customers c left join memberships m on c.customer_id = m.customer_id
left join bookings b on c.customer_id = b.customer_id;