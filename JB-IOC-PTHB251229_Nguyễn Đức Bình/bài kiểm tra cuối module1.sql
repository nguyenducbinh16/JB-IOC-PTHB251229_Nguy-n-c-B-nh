--1 tạo bảng--
create table customer(
customer_id varchar(5) primary key,
customer_full_name varchar(100) not null,
customer_email varchar(100) not null unique,
customer_phone varchar(100) not null,
customer_address varchar(255) not null
);
create table room(
room_id varchar(5) primary key,
room_type varchar(50) not null,
room_price decimal(10,2) not null,
room_status varchar(20) not null,
room_area int not null
);

create table booking(
booking_id int primary key,
customer_id varchar(5) not null,
room_id varchar(5) not null,
check_in_date date not null,
check_out_date date not null,
total_amount decimal(10,2) not null,
constraint fk_customer
	FOREIGN key (customer_id)
	REFERENCES customer(customer_id),
constraint fk_room
	foreign key (room_id)
	references room(room_id)
);
create table payment(
payment_id int primary key,
booking_id int not null,
payment_method varchar(50) not null,
payment_date date not null,
payment_amount decimal(10,2) not null,
constraint fk_booking
	foreign key (booking_id)
	references booking(booking_id)
);
--2 chèn dữ liệu--
insert into customer(customer_id, customer_full_name, customer_email, customer_phone, customer_address) values
('C001', 'Nguyen Tu Anh', 'tu.nguyen@example.com', '0912345678', 'Hanoi, Vietnam'),
('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0923456789', 'Ho Chi Minh, Vietnam'),
('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0934567890', 'Danang, Vietnam'),
('C004', 'Pham hoang Nam', 'nam.pham@example.com', '0945678901', 'Hue, Vietnam'),
('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0956789012', 'Hai Phong, Vietnam');

insert into room(room_id, room_type, room_price, room_status, room_area) values
('R001', 'single', 100.0, 'available', 25),
('R002', 'double', 150.0, 'booked', 40),
('R003', 'suite', 250.0, 'available', 60),
('R004', 'single', 120.0, 'booked', 30),
('R005', 'double', 160.0, 'available', 35);

insert into booking(booking_id, customer_id, room_id, check_in_date, check_out_date, total_amount) values
(1, 'C001', 'R001', '2025-03-01', '2025-03-05', 400.0),
(2, 'C002', 'R002', '2025-03-02', '2025-03-06', 600.0),
(3, 'C003', 'R003', '2025-03-03', '2025-03-07', 1000.0),
(4, 'C004', 'R004', '2025-03-04', '2025-03-08', 480.0),
(5, 'C005', 'R005', '2025-03-05', '2025-03-09', 800.0);

insert into payment(payment_id, booking_id, payment_method, payment_date, payment_amount) values
(1, 1, 'cash', '2025-03-05', 400.0),
(2, 2, 'cash card', '2025-03-06', 600.0),
(3, 3, 'bank transfer', '2025-03-07', 1000.0),
(4, 4, 'cash', '2025-03-08', 480.0),
(5, 5, 'cash card', '2025-03-09', 800.0);
--3 cập nhập dữ liệu--
update booking
set total_amount = room_price * (check_out_date - check_in_date)


--4 xoá dữ liệu--
delete from payment
where payment_method = 'cash'
	and payment_amount < 500;


--5--
select 
	customer_id,
	customer_full_name,
	customer_email,
	customer_phone,
	customer_address
from customer
order by customer_full_name asc;
--6--
select 
	room_id,
	room_type,
	room_price,
	room_area
from room
order by room_price desc;
--7--
select
	c.customer_id,
	c.customer_full_name,
	b.room_id,
	b.check_in_date,
	b.check_out_date
from booking b
join customer c on b.customer_id = c.customer_id
join room r on b.room_id = r.room_id;
--8--
select
    c.customer_id,
    c.customer_full_name,
    p.payment_method,
    sum(p.payment_amount) as tong_tien_thanh_toan
from customer c
join booking b on c.customer_id = b.customer_id
join payment p on b.booking_id = p.booking_id
group by
    c.customer_id,
    c.customer_full_name,
    p.payment_method
order by tong_tien_thanh_toan desc;

--9--
select * from customer
order by customer_full_name
limit 3 offset 1;
--10--
select
    c.customer_id,
    c.customer_full_name,
    count(b.room_id) as so_luong_phong_da_dat
from customer c
join booking b on c.customer_id = b.customer_id
join room r on b.room_id = r.room_id
group by c.customer_id, c.customer_full_name
having count(b.room_id) >= 2
  and sum(r.room_price) > 1000;

--11--
select
    r.room_id,
    r.room_type,
    r.room_price,
    sum(r.room_price) as tong_tien_thanh_toan
from room r
join booking b on r.room_id = b.room_id
group by 
	r.room_id,
	r.room_type, 
	r.room_price
having sum(r.room_price) < 1000
   and count(distinct b.customer_id) >= 3;

--12--
select
    c.customer_id,
    c.customer_full_name,
    sum(p.payment_amount) as tong_tien_thanh_toan
from customer c
join booking b on c.customer_id = b.customer_id
join payment p on b.booking_id = p.booking_id
group by
    c.customer_id,
    c.customer_full_name
having sum(p.payment_amount) > 1000;

--13--
select 
	customer_id,
	customer_full_name,
	customer_email,
	customer_phone,
	customer_address
from customer
where customer_full_name ilike '%minh%'
	or customer_address ilike '%hanoi%'
order by customer_full_name asc;
--14--
select 
	room_id,
	room_type,
	room_price
from room
order by room_price desc
limit 5 offset 5;

--15--
create or replace view view_room_customer as 
	select
		c.customer_id,
		c.customer_full_name,
		r.room_id,
		r.room_type
	from customer c
	join booking b on b.customer_id = c.customer_id
	join room r on r.room_id = b.room_id
	where b.check_in_date < '2025-03-10';
--16--
create or replace view view_room_customer_1 as
	select
		c.customer_id,
		c.customer_full_name,
		r.room_id,
		r.room_area
	from booking b
	join customer c on c.customer_id = b.customer_id
	join room r on r.room_id = b.room_id
	where r.room_area > 30;
--17--
create or replace function check_insert_booking()
returns trigger
language plpgsql
as $$
begin
    if new.check_in_date > new.check_out_date then
        raise exception 'ngày đặt phòng không thể sau ngày trả phòng được !';
    end if;

    return new;
end;
$$;
create trigger check_insert_booking
before insert on booking
for each row
execute function check_insert_booking();
--18--
create or replace function update_room_status_on_booking()
returns trigger
language plpgsql
as $$
begin
    update room
    set room_status = 'booked'
    where room_id = new.room_id;

    return new;
end;
$$;
create trigger update_room_status_on_booking
after insert on booking
for each row
execute function update_room_status_on_booking();

--cau 19--
create or replace procedure add_customer(
    p_customer_id varchar(5),
    p_customer_full_name varchar(100),
    p_customer_email varchar(100),
    p_customer_phone varchar(100),
    p_customer_address varchar(255)
)
language plpgsql
as $$
begin
    insert into customer(
        customer_id,
        customer_full_name,
        customer_email,
        customer_phone,
        customer_address
    )
    values (
        p_customer_id,
        p_customer_full_name,
        p_customer_email,
        p_customer_phone,
        p_customer_address
    );
end;
$$;
call add_customer(
    'c001',
    'nguyen van a',
    'a@gmail.com',
    '0123456789',
    'ha noi'
);
select * from customer;
--cau 20--
create or replace procedure add_payment(
    p_payment_id int,
    p_booking_id int,
    p_payment_method varchar(50),
    p_payment_amount decimal(10,2),
    p_payment_date date
)
language plpgsql
as $$
begin
    insert into payment(
        payment_id,
        booking_id,
        payment_method,
        payment_amount,
        payment_date
    )
    values (
        p_payment_id,
        p_booking_id,
        p_payment_method,
        p_payment_amount,
        p_payment_date
    );
end;
$$;
call add_payment(
    1,
    2,
    'cash',
    500000,
    '2025-02-06'
);
select * from payment;








