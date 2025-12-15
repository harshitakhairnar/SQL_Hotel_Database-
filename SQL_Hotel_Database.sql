# Assignment 1

# QUE 1.Create a database named HotelDB
create database HotelDB;
use HotelDB;

# QUE 2.Create a table Rooms with columns: room_id, room_type, price_per_night, status.
create table Rooms(room_id int, room_type varchar(25), price_per_night int, status varchar(25));

# QUE 3.Create a table Guests with columns: guest_id, full_name, phone, email.
create table Guests(guest_id int, full_name varchar(50), phone int, email varchar(25));

# QUE 4.Create a table Bookings with columns: booking_id, guest_id, room_id, check_in_date, check_out_date, total_amount.
create table Bookings(booking_id int, guest_id int, room_id int, check_in_date date, check_out_date date, total_amont int);

# QUE 5.Add a new column payment_status to Bookings.
alter table Bookings add payment_status varchar(25);

# QUE 6. Modify the size of column status in Rooms.
alter table Rooms modify status varchar(30);

# QUE 7. Remove the column phone from Guests.
alter table Guests drop column phone;

# QUE 8. Create a table Staff with columns staff_id, staff_name, role.
create table Staff(staff_id int, staff_name varchar(25), role varchar(30));

# QUE 9. Drop the table Staff.
drop table Staff;

# QUE 10. Insert 5 sample records into Rooms.
insert into Rooms(room_id, room_type, price_per_night, status) values
(101, 'Single', 100, 'Available'),
(102, 'Double', 200, 'Available'),
(103, 'Luxury', 300, 'Booked'),
(104, 'Single', 150, 'Available'),
(105, 'Luxury', 300, 'Available');

# QUE 11. Insert 5 sample records into Guests.
insert into Guests(guest_id, full_name, email) values
(1, 'harshita khairnar', 'harshu21@gmail.com'),
(2, 'vaishnavi pund', 'vaishu10@gmaill.com'),
(3, 'neha nigade', 'neha2@gmail.com'),
(4, 'ashwini saundore', 'ashwini19@gmail.com'),
(5, 'anuja patil', 'anuja23@gmail.com');

# QUE 12. Insert 5 sample records into Bookings.
insert into Bookings(booking_id, guest_id , room_id, check_in_date, check_out_date, total_amont, payment_status) values
(111, 1, 101, "2025-11-25", "2025-11-28", 2000, 'Paid'),
(112, 2, 102, "2025-11-24", "2025-11-27", 5000, 'Pending'),
(113, 3, 103, "2025-11-26", "2025-11-30", 4000, 'Paid'),
(114, 4, 104, "2025-11-25", "2025-11-26", 8000, 'Cancel'),
(115, 5, 105, "2025-11-27", "2025-11-29", 9000, 'Pending');

# QUE 13. Update status of all rooms where room_type = 'Deluxe' or 'Single'.
update Rooms
set status = 'Available'
where room_type = 'Single';

# QUE 14. Increase price_per_night of Suite rooms by 500.
update Rooms
set price_per_night = price_per_night + 500
where room_type = 'Double';

# QUE 15. Delete the guest record where guest_id = 3.
delete from Guests
where guest_id = 3;

# QUE 16. Update payment_status to 'PAID' for booking_id = 2 or 112.
update Bookings
set payment_status = 'Paid'
where booking_id = 112;

# QUE 17. Select all rooms where status = 'Available'.
select * from Rooms
where status = 'Available';

# QUE 18. Select guest details where full_name = 'Amit Sharma' or 'neha nigade'.
select * from Guests 
where full_name = 'neha nigade';

# QUE  19. Select all bookings where payment_status = 'Pending'.
select * from Bookings
where payment_status = 'Pending';

# QUE 20. Select room details where room_type = 'Suite' or 'Single'
select * from Rooms 
where room_type = 'Single';

# QUE 21. Fetch guest details where email = 'abc@gmail.com'
select * from Guests
where email = 'neha2@gmail.com';

# QUE 22. Select bookings where total_amount > 8000.
select * from Bookings 
where total_amont > 8000;

# QUE  23. Select rooms where price_per_night < 4000
select * from Rooms 
where price_per_night < 4000;

# QUE  24. Display bookings where room_id = 101.
select * from Bookings 
where room_id = 101;

# QUE 25. Select guests where guest_id > 2
select * from Guests
where guest_id > 2;

# QUE 26. Select rooms where price_per_night = 5000
select * from Rooms
where price_per_night = 5000;

# QUE 27. Select bookings where check_in_date = '2024-02-01'.
select * from Bookings
where check_in_date = "2024-01-01";

# QUE 28. Select guests where full_name = 'Roshni Yadav' or 'anuja patil'.
select * from Guests
where full_name = 'anuja patil';

# QUE 29. Create a user hotel_user with password "hotel123"
create user 'hotel_user@localhost' identified by "hotel123"

# QUE 30. Grant SELECT permission on all tables to hotel_user
grant select on Bookings to 'hotel_user@localhost';
grant select on Guests to 'hotel_user@localhost';
grant select on Rooms to 'hotel_user@localhost';

# QUE 31. Revoke SELECT permission from hotel_user.
 revoke select on Bookings from 'hotel_user@localhost';
 revoke select on Guests from 'hotel_user@localhost';
 revoke select on Rooms from 'hotel_user@localhost';

# QUE 32. Begin a transaction and update price of all rooms to 4500, then ROLLBACK.
update Rooms
set price_per_night = 4500;
rollback;

# QUE 33. Begin a transaction and insert a new guest record, then COMMIT.
insert into Guests (guest_id, full_name, email)values 
(6, 'Amit Joshi', 'amit.joshi@example.com');
commit

# QUE 34 Delete all records in Bookings inside a transaction, then ROLLBACK.
delete from Bookings
rollback;

# QUE 35. Select rooms where status = 'Occupied'.
select * from Rooms
where  status = 'Occupied';

# QUE 36. Select bookings where total_amount >= 10000.
select * from Bookings
where Total_amount >= 10000;

# QUE 37. Select guests where email = 'xyz@yahoo.com'.
select * from Guests
where email = 'xyz@yahoo.com';

# QUE 38. Select rooms where room_type = 'Deluxe'.
select * from Rooms
where Room_type = 'Deluxe';

# QUE 39 Select bookings where booking_id = 1.
select * from Bookings
where Booking_id = 1;

#QUE 40. Select guests where guest_id = 5.
select *from Guests
where guest_id = 5;


# Asssignment 2
use HotelDB;

# 1. Add a PRIMARY KEY constraint to Rooms(room_id), Guests(guest_id), and Bookings(booking_id).
alter table Rooms add primary key (room_id);
alter table Guests add primary key (guest_id);
alter table Bookings add primary key (booking_id);

select room_id, count(*) 
from Rooms
group by room_id
having count(*) > 1;

select * from Rooms
where room_id = 101;

delete from Rooms
where room_id = 101
limit 1;

update Rooms set room_id = 106 where room_id = 101
limit 1;
update Rooms set room_id = 107 where room_id = 101
limit 1;

# 2. Add a UNIQUE constraint on Guests(email).
alter table Guests add unique (email);

# 3. Add a NOT NULL constraint on Rooms(room_type).
alter table Rooms modify room_type varchar(25) not null;

# 4. Add a CHECK constraint ensuring Rooms(price_per_night) > 0.
alter table Rooms add constraint price_per_night check (price_per_night > 0);

# 5. Add a FOREIGN KEY constraint linking Bookings(guest_id) to Guests(guest_id).
alter table Bookings add constraint foreign key (guest_id) references Guests(guest_id);

# 6. Add a FOREIGN KEY constraint linking Bookings(room_id) to Rooms(room_id).
alter table Bookings add constraint foreign key (room_id) references Rooms(room_id);

# 7. Add a DEFAULT value 'Pending' to Bookings(payment_status).
alter table Bookings Drop Column payment_status ;

Alter Table Bookings Add Column payment_status varchar(25) Default ("Pending");

# 8. Add a CHECK constraint ensuring Bookings(total_amount) >= 0.
alter table Bookings add constraint total_amont check(total_amont >= 0);

# 9. Display each room_type along with the count of rooms for that type.
select room_type, count(*)
from Rooms 
group by room_type;

# 10. Show room types where the number of rooms is greater than 3.
select room_type, count(*)
from Rooms
group by room_type
having count(*) > 3;

# 11. Count how many bookings each guest has made.
select guest_id, count(*)
from Bookings
group by guest_id;

insert into Guests (guest_id, full_name, email) values
(3, 'neha nigade', 'neha2@gmail.com');

insert into Bookings(booking_id, guest_id , room_id, check_in_date, check_out_date, total_amont, payment_status) values
(111, 1, 101, "2025-11-25", "2025-11-28", 2000, 'Paid'),
(112, 2, 102, "2025-11-24", "2025-11-27", 5000, 'Pending'),
(113, 3, 103, "2025-11-26", "2025-11-30", 4000, 'Paid'),
(114, 4, 104, "2025-11-25", "2025-11-26", 8000, 'Cancel'),
(115, 5, 105, "2025-11-27", "2025-11-29", 9000, 'Pending');

# 12. Display guests whose total number of bookings is more than 2.
select guest_id, count(*)
from Bookings
group by guest_id
having count(*) > 2;

insert into Bookings(booking_id, guest_id , room_id, check_in_date, check_out_date, total_amont, payment_status)  values 
(116, 6, 102, "2025-11-20", "2025-11-22", 3500, 'Paid'),
(117, 7, 103, "2025-11-10", "2025-11-12", 4000, 'Paid');

# 13. Find the total revenue generated per room_id.
select room_id, sum(total_amont)
from Bookings
group by room_id;

# 14. Display the distinct list of room statuses.
select distinct status
from Rooms;

# 15. Show distinct payment_status values.
select distinct payment_status
from Bookings;

# 16. Retrieve bookings where total_amount is between 3000 and 8000.
select * from Bookings
where total_amont between 3000 and 8000;

# 17. Retrieve rooms where price_per_night is not between 2000 and 5000.
select * from Rooms
where price_per_night not between 2000 and 5000;

update Rooms set price_per_night = 100 where room_id = 101;
update Rooms set price_per_night = 200 where room_id = 102;
update Rooms set price_per_night = 150 where room_id = 104;
update Rooms set price_per_night = 300 where room_id = 106;

# 18. Get all bookings with check_in_date between '2024-01-01' and '2024-02-01'.
select * from Bookings
where check_in_date between "2024-01-01" and "2024-02-01";

update Bookings set check_in_date = "2024-01-01" where booking_id = 111;
update Bookings set check_in_date = "2024-03-01" where booking_id = 113;

# 19. Select rooms where room_type is IN ('Deluxe','Suite').
select * from Rooms
where room_type in ('Deluxe','Suite');

update Rooms set room_type = 'Deluxe' where room_id = 103;
update Rooms set room_type = 'Suite' where room_id = 104;

# 20. Retrieve guests whose guest_id is NOT IN (1, 3, 5)
select * from Guests
where guest_id not in (1,3,5);

# 21. Display bookings where payment_status is IN ('Paid','Confirmed').
select * from Bookings
where payment_status in ('Paid','Confirmed');

# 22. Display all rooms ordered by price_per_night ascending.
select * from Rooms
order by price_per_night asc;

# 23. Display all bookings ordered by total_amount descending.
select * from Bookings
order by total_amont desc;

# 24. Show all guests ordered by full_name.
select * from Guests
order by full_name;

# 25. Display the first 5 bookings.
select * from Bookings
limit 5;

# 26. Display 10 guests after skipping the first 5.
select * from Guests
limit 10
offset 5;

# 27. Display the 3 highest-priced rooms.
select * from Rooms
order by price_per_night desc
limit 3;

# 28. Display the top 5 latest bookings by check_in_date.
select * from Bookings
order by check_in_date desc
limit 5;

# 29. Add a CHECK constraint ensuring room_type is only IN ('Deluxe','Suite','Standard') and retrieve all distinct room types.
alter table Rooms add constraint room_type check(room_type in ('Deluxe','Suite','Standard'));

select distinct room_type 
from Rooms;

select * from Rooms 
where room_type not in ('Deluxe', 'Suite', 'Standard');
update Rooms set room_type = 'Standard' where room_type not in ('Deluxe','Suite','Standard');
delete from Rooms where room_type not in ('Deluxe','Suite','Standard');

# 30. Add a CHECK constraint ensuring payment_status IN ('Paid','Pending','Cancelled') and display count by status.
alter table Bookings add constraint payment_status check(payment_status in ('Paid','Pending','Cancelled'));


# 31. Enforce NOT NULL on Guests(full_name) and list guests ordered by full_name.
alter table Guests modify full_name varchar(25) not null;

select * from Guests
order by full_name;

# 32. Add UNIQUE on Rooms(room_number) and display the first 10 room numbers.
alter table Rooms add room_number int;

update Rooms set room_number = 10 where room_id = 101;
update Rooms set room_number = 20 where room_id = 102;
update Rooms set room_number = 30 where room_id = 103;
update Rooms set room_number = 40 where room_id = 104;
update Rooms set room_number = 50 where room_id = 105;
update Rooms set room_number = 60 where room_id = 106;
update Rooms set room_number = 70 where room_id = 107;

alter table Rooms add constraint unique (room_number);

select room_number
from Rooms
order by room_id
limit 10;

# 33. Add a CHECK ensuring check_out_date >= check_in_date and retrieve bookings between two dates.
alter table Bookings add constraint check_out_date check(check_out_date >= check_in_date);

select * from Bookings
where check_out_date between "2025-11-01" and "2025-12-30";

# 34. Add a DEFAULT status 'Available' to Rooms and fetch rooms where status IN ('Available','Under Maintenance').
alter table Rooms modify status varchar(25) default 'Available';

select * from Rooms
where status in ('Available','Under Maintenance');

# 35. Show the room_type generating the highest total revenue.
select room_type, sum(total_amont)
from Bookings
group by room_type
order by sum(total_amont) desc
limit 1;

# 36. Display top 3 guests who spent the most across all bookings.
select guest_id, sum(total_amont)
from bookings
group by guest_id
order by sum(total_amont) desc
limit 3;

# 37. Show all room types and their average price_per_night.
select room_type, avg(price_per_night)
from Rooms
group by room_type;

# 38. Display booking counts for each payment_status where count > 5.
select payment_status, count(*)
from Bookings
group by payment_status
having count(*) > 5;

insert into Rooms(room_id, room_type, price_per_night, status, room_number) values
(108, 'Standard', 300, 'Available', '102'),
(109, 'Suite', 1300, 'Available', '503'),
(110, 'Standard', 300, 'Available', '103'),
(111, 'Deluxe', 600, 'Available', '304'),
(112, 'Suite', 1500, 'Available', '504'),
(113, 'Standard', 500, 'Available', '104'),
(114, 'Deluxe', 800, 'Under Maintenance', '305'),
(115, 'Suite', 1500, 'Available', '505'),
(116, 'Standard', 500, 'Available', '105'),
(117, 'Deluxe', 800, 'Available', '306'),
(118, 'Suite', 1500, 'Available', '506'),
(119, 'Standard', 500, 'Available', '106'),
(120, 'Deluxe', 800, 'Available', '307'),
(121, 'Suite', 1500, 'Available', '507'),
(122, 'Standard', 500, 'Under Maintenance', '107'),
(123, 'Deluxe', 135, 'Available', '308'),
(124, 'Suite', 230, 'Available', '508'),
(125, 'Standard', 90, 'Available', '108'),
(126, 'Deluxe', 150, 'Available', '309'),
(127, 'Suite', 240, 'Available', '509'),
(128, 'Standard', 85, 'Available', '109'),
(129, 'Deluxe', 145, 'Available', '310'),
(130, 'Suite', 250, 'Available', '510'),
(131, 'Standard', 95, 'Available', '110'),
(132, 'Deluxe', 120, 'Available', '136'),
(133, 'Suite', 200, 'Available', '511'),
(134, 'Standard', 80, 'Under Maintenance', '111'),
(135, 'Deluxe', 130, 'Available', '137'),
(136, 'Suite', 210, 'Available', '512'),
(138, 'Standard', 85, 'Available', '112'),
(139, 'Deluxe', 140, 'Available', '138'),
(140, 'Suite', 220, 'Available', '513'),
(141, 'Standard', 90, 'Available', '113'),
(142, 'Deluxe', 150, 'Available', '139'),
(143, 'Suite', 230, 'Under Maintenance', '514'),
(144, 'Standard', 95, 'Available', '114'),
(145, 'Deluxe', 125, 'Available', '140'),
(146, 'Suite', 240, 'Available', '515'),
(147, 'Standard', 85, 'Available', '115'),
(148, 'Deluxe', 477, 'Available', 688),
(149, 'Suite', 997, 'Under Maintenance', '244'),
(150, 'Standard', 563, 'Under Maintenance', '121'),
(151, 'Standard', 731, 'Available', '210'),
(152, 'Deluxe', 555, 'Available', '87');

insert into Guests(guest_id, full_name, email) values
(7, 'Arjun Iyer', 'arjun.iyer@gmail.com'),
(8, 'Riya Kapoor', 'riya.kapoor@gmail.com'),
(9, 'Shaurya Malhotra', 'shaurya@gmail.com'),
(10, 'Meera Choudhury', 'meera@gmail.com'),
(11, 'Karan Desai', 'karan.desai@gmail.com'),
(12, 'Anika Bhatia', 'anikabhatia@gmail.com'),
(13, 'Devansh Kumar', 'devanshkumar@gmail.com'),
(14, 'Naina Saxena', 'naina.saxena@gmail.com'),
(15, 'Yash Khanna', 'yash.khanna@gmail.com'),
(16, 'Aanya Chatterjee', 'aanya@gmail.com'),
(17, 'Raghav Pillai', 'raghav@gmail.com'),
(18, 'Tanya Dutta', 'tanya.dutta@gmail.com'),
(19, 'Vihaan Agarwal', 'vihaan@gmail.com'),
(20, 'Sneha Nambiar', 'sneha@gmail.com'),
(21, 'Ishaan Trivedi', 'ishaan@gmail.com'),
(22, 'Suhana Rathi', 'suhana.rathi@gmail.com'),
(23, 'Arnav Mukherjee', 'arnav@gmail.com'),
(24, 'Kiara Menon', 'kiaramenon@gmail.com'),
(25, 'Reyansh Chawla', 'reyansh@gmail.com'),
(26, 'Prisha Bedi', 'prisha.bedi@gmail.com'),
(27, 'Lakshya Tandon', 'lakshya@gmail.com'),
(28, 'Aarohi Sinha', 'aarohi.sinha@gmail.com'),
(29, 'Shaan Verma', 'shaan.verma@gmail.com'),
(30, 'Mahi Nair', 'mahi.nair@gmail.com'),
(31, 'Atharv Kapoor', 'atharvkapoor@gmail.com'),
(32, 'Ira Joshi', 'ira.joshi@gmail.com'),
(33, 'Krish Malhotra', 'krishmalhotra@gmail.com'),
(34, 'Anvi Choudhury', 'anvi@gmail.com'),
(35, 'Rudra Desai', 'rudra.desai@gmail.com'),
(36, 'Diya Bhatia', 'diya.bhatia@gmail.com'),
(37, 'Shaurya Kumar', 'shaurya.kumar@gmail.com'),
(38, 'Nisha Saxena', 'nisha.saxena@gmail.com'),
(39, 'Yuvan Khanna', 'yuvan.khanna@gmail.com'),
(40, 'Aarohi Chatterjee', 'aarohi@gmail.com'),
(41, 'Raghav Pillai', 'raghav.pillai2@gmail.com'),
(42, 'Tara Dutta', 'tara.dutta@gmail.com'),
(43, 'Vihaan Agarwal', 'vihaan.agarwal2@gmail.com'),
(44, 'Sneha Nambiar', 'sneha3@gmail.com'),
(45, 'Ishaan Trivedi', 'ishaant34@gmail.com'),
(46, 'Suhana Rathi', 'suhana56@gmail.com');




select * from Bookings;
drop table Bookings; 
insert into Bookings (booking_id, guest_id, room_id, check_in_date, check_out_date, total_amont, payment_status) values
(118, 8, 108, '2023-01-05', '2023-01-07', 3750, 'Pending'),
(119, 9, 109, '2023-02-12', '2023-02-15', 6000, 'Cancelled'),
(120, 10, 110, '2023-03-08', '2023-03-09', 1500, 'Confirmed'),
(121, 11, 111, '2023-04-14', '2023-04-16', 3000, 'Paid'),
(122, 12, 112, '2023-05-20', '2023-05-22', 4400, 'Pending'),
(123, 13, 113, '2023-06-01', '2023-06-03', 2850, 'Cancelled'),
(124, 14, 114, '2023-07-10', '2023-07-12', 4050, 'Confirmed'),
(125, 15, 115, '2023-08-05', '2023-08-07', 6900, 'Paid'),
(126, 16, 116, '2023-09-18', '2023-09-19', 2550, 'Pending'),
(127, 17, 117, '2023-10-22', '2023-10-25', 5400, 'Cancelled'),
(128, 18, 118, '2023-11-03', '2023-11-05', 1440, 'Confirmed'),
(129, 19, 119, '2024-01-15', '2024-01-18', 3600, 'Paid'),
(130, 20, 120, '2024-02-08', '2024-02-11', 4950, 'Pending'),
(131, 21, 121, '2024-03-12', '2024-03-15', 7500, 'Cancelled'),
(132, 22, 122, '2024-04-20', '2024-04-21', 2700, 'Confirmed'),
(133, 23, 123, '2024-05-05', '2024-05-08', 3900, 'Paid'),
(134, 24, 124, '2024-06-10', '2024-06-13', 6600, 'Pending'),
(135, 25, 125, '2024-07-15', '2024-07-16', 2850, 'Cancelled'),
(136, 26, 126, '2024-08-20', '2024-08-22', 4200, 'Confirmed'),
(137, 27, 127, '2024-09-25', '2024-09-27', 5100, 'Paid'),
(138, 28, 128, '2024-10-10', '2024-10-11', 2400, 'Pending'),
(139, 29, 129, '2024-11-01', '2024-11-04', 4050, 'Cancelled'),
(140, 30, 130, '2024-11-10', '2024-11-12', 6000, 'Confirmed'),
(141, 31, 131, '2024-12-05', '2024-12-07', 1800, 'Paid'),
(142, 32, 132, '2025-01-01', '2025-01-04', 4800, 'Pending'),
(143, 33, 133, '2025-02-10', '2025-02-12', 2850, 'Cancelled'),
(144, 34, 134, '2025-03-15', '2025-03-18', 3900, 'Confirmed'),
(145, 35, 135, '2025-04-20', '2025-04-23', 7200, 'Paid'),
(146, 36, 136, '2025-05-05', '2025-05-07', 2550, 'Pending'),
(147, 37, 137, '2025-06-10', '2025-06-13', 4500, 'Cancelled'),
(148, 38, 138, '2025-07-01', '2025-07-03', 3750, 'Confirmed'),
(149, 39, 139, '2025-08-15', '2025-08-18', 6000, 'Paid'),
(150, 40, 140, '2025-09-05', '2025-09-08', 4200, 'Pending'),
(151, 41, 141, '2025-10-10', '2025-10-13', 5100, 'Cancelled'),
(152, 42, 142, '2025-11-01', '2025-11-03', 2700, 'Confirmed'),
(153, 43, 143, '2025-11-10', '2025-11-13', 3900, 'Paid'),
(154, 44, 144, '2025-12-05', '2025-12-08', 6600, 'Pending'),
(155, 45, 145, '2025-12-15', '2025-12-18', 2850, 'Cancelled'),
(156, 46, 146, '2025-12-20', '2025-12-23', 4200, 'Confirmed'),
(157, 47, 147, '2025-12-25', '2025-12-28', 5100, 'Paid'),
(158, 48, 148, '2025-12-28', '2025-12-30', 2400, 'Pending'),
(159, 49, 149, '2025-12-29', '2026-01-01', 4050, 'Cancelled'),
(160, 50, 150, '2025-12-30', '2026-01-02', 6000, 'Confirmed'),
(161, 51, 151, '2025-12-31', '2026-01-03', 1800, 'Paid'),
(162, 52, 152, '2025-12-31', '2026-01-03', 4800, 'Pending');

# 39. List the 5 most expensive bookings, skipping the top 2.
select * from Bookings
order by total_amont desc
limit 5 
offset 2;

# 40. Display distinct guest_id values from Bookings where total_amount is between 4000 and 12000.
select distinct guest_id 
from Bookings
where total_amont between 4000 and 12000;


# Assignment 3
use hoteldb;

# 1. Display full_name in UPPER case. 
select upper(full_name) from guests;

# 2. Display full_name in lower case. 
select lower(full_name) from guests;

#3. Display full_name along with LENGTH of the name.
select length(full_name) from guests;
 
# 4. Display TRIM(full_name) removing spaces. 
select trim(full_name) from guests;

# 5. Return the first 5 characters of room_type. 
select substring(room_type,1,5) from rooms;

# 6. Display CONCAT(full_name, ' - ', city). 
alter table guests add city varchar(20);
select concat(full_name, '-', city) from guests;
select * from guests;

# 7. Replace “gmail” with “email” in email.
select replace(email, 'gmail', 'email') from guests;

# 8. Display YEAR of check_in_date.
select year(check_in_date) from bookings;

# 9. Display MONTH of check_out_date.
select month(check_out_date) from bookings;

# 10. Display DAY(check_in_date).
select day(check_in_date) from bookings;

# 11. Calculate number of nights stayed (check_out_date – check_in_date).
select datediff(check_out_date,check_in_date) from bookings; 

# 12. Display week number from check_in_date.
select week(check_in_date) from bookings;

# 13. Format check_in_date as DD/MM/YYYY. 
select date_format(check_in_date,'%d-%M-%Y') from bookings;

# 14. Calculate number of months between check_in_date and check_out_date. 
select timestampdiff(month,check_in_date,check_out_date) from bookings;

# 15. Round price_per_night to nearest integer.
select round(price_per_night) from rooms;

# 16. Round total_amount up using CEILING.
select ceil(total_amont) from bookings;

# 17. Round total_amount down using FLOOR.
select floor(total_amont) from bookings;

# 18. Display ABS(price_per_night – 5000).
select abs(price_per_night - 5000) from rooms;

# 19. Display MOD(total_amount, 1000).
select mod(total_amont, 1000) from bookings;

# 20. Display total_amount increased by 18% GST (total_amount * 1.18).
select total_amont * 1.18 from bookings;

# 21. Find the maximum price_per_night.
select max(price_per_night) from rooms;

# 22. Find the minimum total_amount.
select min(total_amont) from bookings;

# 23. Find the total booking revenue.
select sum(total_amont) from bookings;

# 24. Find the average price_per_night.
select avg(price_per_night) from rooms;

# 25. Count total number of bookings.
select count(*) from bookings;

# 26. Count distinct payment_status values. 


# 27. Count number of guests in each city (GROUP BY allowed).
select count(*) from guests;

# 28. Find average revenue per room_id (GROUP BY room_id).
select room_id, avg(total_amont)
from bookings
group by room_id;

# 29. Display ASCII value of the first letter in room_type. 
select ascii(substring(room_type, 1, 1)) 
from rooms;

# 30. Display length of each email. 
select email, length(email) 
from guests;

# 31. Capitalize first letter of room_type and lowercase rest. 


# 32. Add 3 days to check_in_date. 
select date_Add(check_in_date, interval 3 day)
from bookings;

# 33. Add 1 month to check_in_date. 
select date_add(check_in_date, interval 1 month)
from bookings;

# 34. Display check_in_date + INTERVAL 5 DAY. 
select check_in_date + interval 5 day
from bookings;

# 35. Display price_per_night converted to integer using CAST. 


# 36. Display total_amount prefixed with currency symbol (₹).
select concat("₹",total_amont) from bookings;
