create database ems;
use ems;
create table Events (event_id int primary key,event_name varchar(100) ,event_type varchar(50),event_date date,venue varchar(100),registration_fee decimal(10, 2));
INSERT INTO Events
(event_id, event_name, event_type, event_date, venue, registration_fee)
VALUES
(101, 'AI Summit 2026', 'Workshop', '2026-08-05', 'Hyderabad', 1500),
(102, 'Cloud Computing Expo', 'Conference', '2026-08-08', 'Bengaluru', 2000),
(103, 'Data Science Bootcamp', 'Workshop', '2026-08-12', 'Chennai', 1200),
(104, 'Cyber Security Meet', 'Seminar', '2026-08-15', 'Visakhapatnam', 800),
(105, 'Web Development Hackathon', 'Hackathon', '2026-08-18', 'Vijayawada', 500),
(106, 'Machine Learning Conference', 'Conference', '2026-08-20', 'Hyderabad', 1800),
(107, 'DevOps Hands-on Lab', 'Workshop', '2026-08-23', 'Pune', 1000),
(108, 'Tech Career Connect', 'Seminar', '2026-08-25', 'Kochi', 600);
select * from events;

create table Participants (participant_id int primary key,participant_name varchar(100) ,email varchar(100),phone varchar(15),city varchar(50));

INSERT INTO Participants
(participant_id, participant_name, email, phone, city)
VALUES
(201, 'Aarav', 'aarav@gmail.com', '9876501001', 'Hyderabad'),
(202, 'Bhavya', 'bhavya@gmail.com', '9876501002', 'Vijayawada'),
(203, 'Charan', 'charan@gmail.com', '9876501003', 'Visakhapatnam'),
(204, 'Divya', 'divya@gmail.com', '9876501004', 'Bengaluru'),
(205, 'Esha', 'esha@gmail.com', '9876501005', 'Chennai'),
(206, 'Farhan', 'farhan@gmail.com', '9876501006', 'Mumbai'),
(207, 'Gopi', 'gopi@gmail.com', '9876501007', 'Warangal'),
(208, 'Harini', 'harini@gmail.com', '9876501008', 'Guntur'),
(209, 'Ishaan', 'ishaan@gmail.com', '9876501009', 'Pune'),
(210, 'Kavya', 'kavya@gmail.com', '9876501010', 'Kochi'),
(211, 'Manoj', 'manoj@gmail.com', '9876501011', 'Hyderabad'),
(212, 'Nandini', 'nandini@gmail.com', '9876501012', 'Bengaluru');

select * from participants;


create table Registrations (registration_id int primary key ,event_id int,participant_id int,registration_date date,registration_status varchar(20),foreign key (event_id) references Events(event_id),foreign key (participant_id) references Participants(participant_id)); 
INSERT INTO Registrations
(registration_id, event_id, participant_id, registration_date, registration_status)
VALUES
(301,101,201,'2026-07-20','Confirmed'),(302,101,202,'2026-07-21','Confirmed'),
(303,102,203,'2026-07-22','Confirmed'),(304,102,204,'2026-07-23','Cancelled'),
(305,103,205,'2026-07-24','Confirmed'),(306,103,206,'2026-07-25','Confirmed'),
(307,104,207,'2026-07-26','Confirmed'),(308,104,208,'2026-07-27','Confirmed'),
(309,105,209,'2026-07-28','Confirmed'),(310,106,210,'2026-07-29','Confirmed'),
(311,106,201,'2026-07-30','Confirmed'),(312,107,211,'2026-07-31','Confirmed'),
(313,107,212,'2026-08-01','Cancelled'),(314,108,203,'2026-08-02','Confirmed'),
(315,103,201,'2026-08-03','Confirmed'),(316,105,205,'2026-08-04','Confirmed');


create table  Attendance (attendance_id INT PRIMARY KEY,registration_id INT,attendance_date DATE,attendance_status VARCHAR(20),FOREIGN KEY (registration_id) REFERENCES Registrations(registration_id));


INSERT INTO Attendance
(attendance_id, registration_id, attendance_date, attendance_status)
VALUES
(401,301,'2026-08-05','Present'),(402,302,'2026-08-05','Present'),
(403,303,'2026-08-08','Present'),(404,305,'2026-08-12','Absent'),
(405,306,'2026-08-12','Present'),(406,307,'2026-08-15','Present'),
(407,308,'2026-08-15','Absent'),(408,309,'2026-08-18','Present'),
(409,310,'2026-08-20','Present'),(410,311,'2026-08-20','Present'),
(411,312,'2026-08-23','Present'),(412,314,'2026-08-25','Absent'),
(413,315,'2026-08-12','Present'),(414,316,'2026-08-18','Present');

create table Certificates (certificate_id INT PRIMARY KEY,registration_id INT,certificate_type VARCHAR(50),issue_date DATE, FOREIGN KEY (registration_id) REFERENCES Registrations(registration_id));

INSERT INTO Certificates
(certificate_id, registration_id, certificate_type, issue_date)
VALUES
(501,301,'Participation','2026-08-05'),(502,302,'Participation','2026-08-05'),
(503,303,'Participation','2026-08-08'),(504,306,'Participation','2026-08-12'),
(505,307,'Participation','2026-08-15'),(506,309,'Winner','2026-08-18'),
(507,310,'Participation','2026-08-20'),(508,311,'Participation','2026-08-20'),
(509,312,'Participation','2026-08-23'),(510,314,'Participation','2026-08-25'),
(511,315,'Participation','2026-08-12');

select * from certificates;

#1 

select event_name as Event , event_type as Type_of_event , venue from events; 

#2
#hyd
select participant_name as Name , email from participants where city='hyderabad';
#benglur
select participant_name as Name , email from participants where city='Bengaluru';


#3
set sql_safe_updates=0;
update events set registration_fee=registration_fee*1.1 where event_type='Workshop';
select * from events where event_type='workshop';

#4
update Registrations set  registration_status='Cancelled' where registration_id=301 or registration_id=310;
select * from Registrations;

#5
select registration_id from Registrations where registration_status='Cancelled' limit 1 ;
delete from attendance where registration_id =(select registration_id from Registrations where registration_status='Cancelled' limit 1) ;
delete from certificates where registration_id =(select registration_id from Registrations where registration_status='Cancelled' limit 1) ;
delete  from Registrations where registration_status='Cancelled' limit 1;

#6
select upper(participant_name) as names from participants; 

#7
select lower(event_name) as Event from events;

#8
select left(event_name,4) from events;

#9
select concat(participant_name,' ',city) as name_and_city from participants;

#10
update events set event_type='Summit' where event_type='Conference';
select * from events;

#11

select event_name from events where month(event_date)=month(current_date());

#12
select dayname(event_date) from events;

#13
select datediff(ev.event_date,reg.registration_date) from  Registrations reg join events ev on ev.event_id=reg.event_id; 

#14
select event_name,date_format(event_date, '%d-%M-%Y') as formatted_date from events;

#15
select certificate_id,date_format(issue_date, '%M-%Y') as issue_month from certificates;

#16
select event_id, count(participant_id) as total_participants from registrations group by event_id;


#17
select event_type,avg(registration_fee) as average_fee from events group by event_type;

#18
select max(registration_fee) as highest_fee from events;

#19
select registration_status, count(registration_status) as total_registrations from registrations group by registration_status;


#20
select ev.event_name , a.attendance_status,count(a.attendance_status) as total from attendance a
join registrations r on a.registration_id=r.registration_id 
join events ev on ev.event_id=r.event_id
group by 1,2;
 
 #21
 select event_type,count(event_type) as total from events group by 1 having count(event_type)>1 ;
 
 #22
 select certificate_type,count(certificate_type) from certificates  group by 1;
 
 #23
 select p.participant_name,e.event_name from participants p 
 join registrations r on r.participant_id=p.participant_id
 join events e on e.event_id = r.event_id;
 
 #24
select e.event_name,p.participant_name,r.registration_date from participants p 
join registrations r on r.participant_id=p.participant_id
join events e on e.event_id = r.event_id;
 
 
 #25
select e.event_name,p.participant_name,a.attendance_status,a.attendance_date from participants p 
join registrations r on r.participant_id=p.participant_id
join events e on e.event_id = r.event_id
join attendance a on a.registration_id=r.registration_id;

#26
select p.participant_name,c.certificate_type from participants p 
join registrations r  on p.participant_id = r.participant_id
join certificates c on c.registration_id=r.registration_id;
 
 #27
 select e.event_name,p.participant_name from events e 
 join registrations r on r.event_id=e.event_id
 join participants p on p.participant_id=r.participant_id;


#28
 select p.participant_name, r.registration_id from participants p 
 left join registrations r on r.participant_id=p.participant_id;
 
 
 #29
 select e.event_name, p.participant_name,r.registration_status, c.certificate_type from events e
join registrations r on e.event_id = r.event_id
join participants p on r.participant_id = p.participant_id
join certificates c on r.registration_id = c.registration_id;
 
 
 #30
select participant_name from participants where participant_id in
 (select participant_id from registrations where event_id in
 (select event_id from events where registration_fee > 
 (select avg(registration_fee)from events)));
 
 #31
select e.event_name, count(r.registration_id) as total from events e
join registrations r on e.event_id = r.event_id
group by e.event_name order by total desc limit 1;

#32
select p.participant_name
from participants p
join registrations r on p.participant_id = r.participant_id
join attendance a on r.registration_id = a.registration_id
where a.attendance_status = 'present'
group by p.participant_id, p.participant_name
having count(a.attendance_id) > (
    select avg(total)
    from (
        select count(a.attendance_id) as total
        from participants p
        join registrations r on p.participant_id = r.participant_id
        join attendance a on r.registration_id = a.registration_id
        where a.attendance_status = 'present'
        group by p.participant_id
    ) x
);
#33
select distinct p.participant_name from participants p
join registrations r on p.participant_id = r.participant_id
join events e on r.event_id = e.event_id
join attendance a on r.registration_id = a.registration_id
where e.event_type = 'workshop'
and a.attendance_status = 'present';

#34
select events.event_name from events join registrations
on events.event_id = registrations.event_id
where registrations.registration_id is null;

#35
create view participant_event_details as
select p.participant_name, e.event_name, e.event_date, r.registration_status, a.attendance_status from participants p
join registrations r on p.participant_id = r.participant_id
join events e on r.event_id = e.event_id
left join attendance a on r.registration_id = a.registration_id;

 
 select * from participant_event_details;

#36
create view event_attendance_summary as
select e.event_name,
count(distinct r.registration_id) as total_registrations,
count(distinct case when a.attendance_status = 'present' then a.attendance_id end) as total_present,
count(distinct case when a.attendance_status = 'absent' then a.attendance_id end) as total_absent
from events e
left join registrations r on e.event_id = r.event_id
left join attendance a on r.registration_id = a.registration_id
group by e.event_id, e.event_name;


select * from event_attendance_summary;


#37
start transaction;

update events
set registration_fee = 2000
where event_id = 101;

savepoint s1;

update registrations
set registration_status = 'cancelled'
where registration_id = 302;

rollback to s1;

commit;

select * from events where event_id = 101;

select * from registrations where registration_id = 302;


#38
#CREATE DEFINER=`root`@`localhost` PROCEDURE `get_registrations`(in pid int)
#select r.registration_id,
 #          e.event_name,
  #         e.event_date,
   #        r.registration_date,
    #       r.registration_status
    #from registrations r
    #join events e on r.event_id = e.event_id
    #where r.participant_id = pid;
#END
call get_registrations(211);



#39
#CREATE DEFINER=`root`@`localhost` PROCEDURE `get_attendance`(in pid int)
#BEGIN
#select count(*) as total_attended
    #from registrations r
    #join attendance a
    #on r.registration_id = a.registration_id
    #where r.participant_id = pid
    #and a.attendance_status = 'Present';

#END

call get_attendance(211);


#40
#CREATE DEFINER=`root`@`localhost` TRIGGER `registrations_AFTER_DELETE` AFTER DELETE ON `registrations` FOR EACH ROW BEGIN
# insert into registrations_archive
#    values (
#        old.registration_id,
#        old.event_id,
#        old.participant_id,
#        old.registration_date,
#        old.registration_status
#    );
#END
create table registrations_archive like registrations;
select * from registrations_archive;
insert into registrations values (999, 101, 201, '2026-11-08', 'Confirmed');
select * from registrations
where registration_id = 999;
delete from registrations
where registration_id = 999;

#41
#CREATE DEFINER=`root`@`localhost` TRIGGER `attendance_AFTER_UPDATE` AFTER UPDATE ON `attendance` FOR EACH ROW BEGIN
# if old.attendance_status <> new.attendance_status then
#        insert into attendance_history
#        values (
#            new.registration_id,
#            old.attendance_status,
#            new.attendance_status,
#            now()
#        );
#    end if;

#END

create table attendance_history (registration_id int,old_status varchar(20),new_status varchar(20),change_date datetime);
select * from attendance_history;
update attendance set attendance_status = 'Absent' where attendance_id = 402;
update attendance set attendance_status = 'Present' where attendance_id = 402;

