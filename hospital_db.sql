drop database hospital_db;
create database hospital_db;
use hospital_db;

-- Bolck Table 
create table block(
blockfloor int not null,
blockcode int not null,
primary key(blockfloor,blockcode)
);
insert into block values
(1,1),(1,2),(1,3), 
(2,1),(2,2),(2,3), 
(3,1),(3,2),(3,3), 
(4,1),(4,2),(4,3); 
select*from block;

-- Room Table
create table room(
roomnumber int primary key,
roomtype varchar(20) not null,
blockfloor int not null,
blockcode int not null,
unavailable char(1) not null,
foreign key(blockfloor,blockcode) references block(blockfloor,blockcode)
);
insert into room values
(101,'Single',1,1,'f'), 
(102,'Single',1,1,'f'), 
(103,'Single',1,1,'f'), 
(111,'Single',1,2,'f'), 
(112,'Single',1,2,'t'), 
(113,'Single',1,2,'f'), 
(121,'Single',1,3,'f'), 
(122,'Single',1,3,'f'), 
(123,'Single',1,3,'f'), 
(201,'Single',2,1,'t'), 
(202,'Single',2,1,'f'), 
(203,'Single',2,1,'f'), 
(211,'Single',2,2,'f'), 
(212,'Single',2,2,'f'), 
(213,'Single',2,2,'t'), 
(221,'Single',2,3,'f'), 
(222,'Single',2,3,'f'), 
(223,'Single',2,3,'f'), 
(301,'Single',3,1,'f'), 
(302,'Single',3,1,'t'), 
(303,'Single',3,1,'f'), 
(311,'Single',3,2,'f'), 
(312,'Single',3,2,'f'), 
(313,'Single',3,2,'f'), 
(321,'Single',3,3,'t'), 
(322,'Single',3,3,'f'), 
(323,'Single',3,3,'f'), 
(401,'Single',4,1,'f'), 
(402,'Single',4,1,'t'), 
(403,'Single',4,1,'f'), 
(411,'Single',4,2,'f'), 
(412,'Single',4,2,'f'), 
(413,'Single',4,2,'f'), 
(421,'Single',4,3,'t'), 
(422,'Single',4,3,'f'), 
(423,'Single',4,3,'f');
select*from room;

-- Physician Table
create table physician(
employeeid int primary key,
name varchar(50) not null,
position varchar(50) not null,
ssn int unique not null
);
insert into physician values
(1,'John Dorian','Staff Internist',111111111), 
(2,'Elliot Reid','Attending Physician',222222222), 
(3,'Christopher Turk','Surgical Attending Physician',333333333), 
(4,'Percival Cox','Senior Attending Physician',444444444), 
(5,'Bob Kelso','Head Chief of Medicine',555555555), 
(6,'Todd Quinlan','Surgical Attending Physician',666666666), 
(7,'John Wen','Surgical Attending Physician',777777777), 
(8,'Keith Dudemeister','MD Resident',888888888), 
(9,'Molly Clock','Attending Psychiatrist',999999999);
select*from physician;

-- Nurse Table
create table nurse(
employeeid int primary key,
name varchar(50) not null,
position varchar(50) not null,
registered char(1) not null,
ssn int unique not null
);
insert into nurse values 
(101,'Carla Espinosa','Head Nurse','t',111111110), 
(102,'Laverne Roberts','Nurse','t',222222220), 
(103,'Paul Flowers','Nurse','f',333333330);
select *from nurse;

-- Department Table
create table department(
department_id int primary key,
name varchar(50) not null,
head int not null,
foreign key(head) references physician(employeeid)
);
 
insert into department values 
(1,'General Medicine',4), 
(2,'Surgery',7), 
(3,'Psychiatry',9);
select*from department;

-- Affiliated_with table
create table affiliated_with(
physician int,
department int,
primaryaffiliation char(1),
primary key(physician,department),
foreign key(physician) references physician(employeeid),
foreign key(department)references department(department_id)
);
 
insert into affiliated_with values 
(1,1,'t'), 
(2,1,'t'), 
(3,1,'f'), 
(3,2,'t'), 
(4,1,'t'), 
(5,1,'t'), 
(6,2,'t'), 
(7,1,'f'), 
(7,2,'t'), 
(8,1,'t'), 
(9,3,'t');
select *from affiliated_with;

-- Patient table
create table patient(
ssn int primary key,
name varchar(50) not null,
address varchar(100) not null,
phone varchar(15) not null,
insuranceid int not null,
pcp int not null,
foreign key(pcp) references physician(employeeid)
);
 
insert into patient values 
(100000001,'John Smith','42 Foobar Lane','555-0256',68476213,1), 
(100000002,'Grace Ritchie','37 Snafu Drive','555-0512',36546321,2), 
(100000003,'Random J. Patient','101 Omgbbq Street','555-1204',65465421,2), 
(100000004,'Dennis Doe','1100 Foobaz Avenue','555-2048',68421879,3);
select*from patient;

-- Appointment table
create table appointment(
appointmentid int primary key,
patient int not null,
prepnurse int,
physician int not null,
start_dt varchar(20) not null,
end_dt varchar(20) not null,
examinationroom char(1) not null,
foreign key(patient) references patient(ssn),
foreign key(prepnurse) references nurse(employeeid),
foreign key(physician) references physician(employeeid)
);
insert into appointment values 
(13216584,100000001,101,1,'24/4/2008','24/4/2008','A'), 
(26548913,100000002,101,2,'24/4/2008','24/4/2008','B'), 
(36549879,100000001,102,1,'25/4/2008','25/4/2008','A'), 
(46846589,100000004,103,4,'25/4/2008','25/4/2008','B'), 
(59871321,100000004,null,4,'26/4/2008','26/4/2008','C'), 
(69879231,100000003,103,2,'26/4/2008','26/4/2008','C'), 
(76983231,100000001,null,3,'26/4/2008','26/4/2008','C'), 
(86213939,100000004,102,9,'27/4/2008','27/4/2008','A'), 
(93216548,100000002,101,2,'27/4/2008','27/4/2008','B'); 
select*from appointment;

-- Madication Table
create table medication(
code int primary key,
name varchar(50) not null,
brand varchar(50),
description varchar(255)
);
 
insert into medication values
(1,'Procrastin-X',null,'N/A'), 
(2,'Thesisin','Foo Labs','N/A'), 
(3,'Awakin','Bar Laboratories','N/A'), 
(4,'Crescavitin','Baz Industries','N/A'), 
(5,'Melioraurin','Snafu Pharmaceuticals','N/A');
select*from medication;

-- Prescription table
create table prescribes(
physician int not null,
patient int not null,
medication int not null,
date varchar(20) not null,
appointment int,
dose int not null,
foreign key(physician)references physician(employeeid),
foreign key(patient) references patient(ssn),
foreign key(medication) references medication(code),
foreign key(appointment) references appointment(appointmentid)
);
 
insert into prescribes values
(1,100000001,1,'24/4/2008',13216584,5), 
(9,100000004,2,'27/4/2008',86213939,10), 
(9,100000004,2,'30/4/2008',null,5);
select*from prescribes;

-- Procedures table
create table procedures(
code int primary key,
name varchar(50) not null,
cost int not null
);
insert into procedures values 
(1,'Reverse Rhinopodoplasty',1500), 
(2,'Obtuse Pyloric Recombobulation',3750), 
(3,'Folded Demiophtalmectomy',4500), 
(4,'Complete Walletectomy',10000), 
(5,'Obfuscated Dermogastrotomy',4899), 
(6,'Reversible Pancreomyoplasty',5600), 
(7,'Follicular Demiectomy',25);
select* from procedures;

-- Trained_in table
create table trained_in(
physician int not null,
treatment int not null,
certificationdate varchar(20) not null,
certificationexpires varchar(20) not null,
primary key(physician,treatment),
foreign key(physician)references physician(employeeid),
foreign key(treatment) references procedures(code)
);
insert into trained_in values
(3,1,'1/1/2008','31/12/2008'), 
(3,2,'1/1/2008','31/12/2008'), 
(3,5,'1/1/2008','31/12/2008'), 
(3,6,'1/1/2008','31/12/2008'), 
(3,7,'1/1/2008','31/12/2008'), 
(6,2,'1/1/2008','31/12/2008'), 
(6,5,'1/1/2007','31/12/2007'), 
(6,6,'1/1/2008','31/12/2008'), 
(7,1,'1/1/2008','31/12/2008'), 
(7,2,'1/1/2008','31/12/2008'), 
(7,3,'1/1/2008','31/12/2008'), 
(7,4,'1/1/2008','31/12/2008'), 
(7,5,'1/1/2008','31/12/2008'), 
(7,6,'1/1/2008','31/12/2008'), 
(7,7,'1/1/2008','31/12/2008');
select*from trained_in;

-- Stay table
create table stay(
stayid int primary key,
patient int not null,
roomnumber int not null,
start_time varchar(20) not null,
end_time varchar(20) not null,
foreign key(patient) references patient(ssn),
foreign key(roomnumber)references room(roomnumber)
);
insert into stay values 
(3215,100000001,111,'1/5/2008','4/5/2008'), 
(3216,100000003,123,'3/5/2008','14/5/2008'), 
(3217,100000004,112,'2/5/2008','3/5/2008');
select*from stay;

-- on_call table
create table on_call(
nurse int not null,
blockfloor int not null,
blockcode int not null,
oncall varchar(20)not null,
oncallend varchar(20) not null,
primary key(nurse,blockfloor,blockcode,oncall),
foreign key(nurse) references nurse(employeeid),
foreign key(blockfloor,blockcode) references block(blockfloor,blockcode)
);
insert into on_call values
(101,1,1,'4/11/2008','4/11/2008'), 
(101,1,2,'4/11/2008','4/11/2008'), 
(102,1,3,'4/11/2008','4/11/2008'), 
(103,1,1,'4/11/2008','4/11/2008'), 
(103,1,2,'4/11/2008','4/11/2008'), 
(103,1,3,'4/11/2008','4/11/2008');
select*from on_call;

-- UnderGoes Table
create table undergoes(
patient int not null,
procedure_id int not null,
stay int not null,
date varchar(20) not null,
physicianassist int not null,
ingnurse int,
foreign key(patient) references patient(ssn),
foreign key(procedure_id) references procedures(code),
foreign key(stay) references stay(stayid),
foreign key (physicianassist)references physician(employeeid),
foreign key(ingnurse) references nurse(employeeid)
);
insert into undergoes values
(100000001,6,3215,'2/5/2008',3,101), 
(100000001,2,3215,'3/5/2008',7,101), 
(100000004,1,3217,'7/5/2008',3,102), 
(100000004,5,3217,'9/5/2008',6,null), 
(100000001,7,3217,'10/5/2008',7,101), 
(100000004,4,3217,'13/5/2008',3,103);
select*from undergoes;

-- Assignment Task

-- 1. Write a query in SQL to obtain the name of the physicians with department who are yet 
-- to be affiliated 
select p.name as physician_name, d.name as department_name
from affiliated_with aw
join physician p on aw.physician = p.employeeid
join department d on aw.department=d.department_id
where aw.primaryaffiliation ='f';

-- 2. Write a query in SQL to obtain the name of the patients with their physicians by whom 
-- they got their preliminary treatment
select pa.name as patient_name,ph.name as physician_name
from patient pa
join physician ph on pa.pcp =ph.employeeid;

 -- 3. Write a query in SQL to find the name of the patients and the number of physicians they 
-- have taken appointment
select pa.name as patient_name, count(distinct a.physician) as
  physician_count
from appointment a
join patient pa on a.patient=pa.ssn
group by pa.name;
 
-- 4. Write a query in SQL to count number of unique patients who got an appointment for 
-- examination room C 
select count(distinct patient) as unique_patients
from appointment
where examinationroom='C';

-- 5. Write a query in SQL to find the name of the patients and the number of the room where 
-- they have to go for their treatment
select pa.name as patient_name,s.roomnumber
from stay s
join patient pa on s.patient =pa.ssn;

-- 6. Write a query in SQL to find the name of the nurses and the room scheduled, where they 
-- will assist the physicians.
select n.name as nurse_name,s.roomnumber
from undergoes u
join nurse n on u.ingnurse =n.employeeid
join stay s on u.stay=s.stayid
where u.ingnurse is not null;
 
-- 7. Write a query in SQL to find the name of the patients who taken the appointment on the 
-- 25th of April at 10 am, and also display their physician, assisting nurses and room no.
select pa.name as patient_name,
ph.name as physician_name,
       n.name as nurse_name,
       a.examinationroom
from appointment a
join patient pa on a.patient = pa.ssn
join physician ph on a.physician = ph.employeeid
left join nurse n on a.prepnurse = n.employeeid
where a.start_dt = '25/4/2008';

-- 8. Write a query in SQL to find the name of patients and their physicians who does not 
-- require any assistance of a nurse 
select pa.name as patient_name, ph.name as physician_name
from appointment a
join patient pa on a.patient =pa.ssn
join physician ph on a.physician =ph.employeeid
where a.prepnurse is null;

-- 9. Write a query in SQL to find the name of the patients, their treating physicians and 
-- medication
select pa.name as patient_name,
       ph.name as physician_name,
       m.name as medication_name
from prescribes pr
join patient pa on pr.patient =pa.ssn
join physician ph on pr.physician =ph.employeeid
join medication m on pr.medication =m.code;
 
-- 10. Write a query in SQL to find the name of the patients who taken an advanced 
-- appointment, and also display their physicians and medication.
select pa.name as patient_name,
	   ph.name as physician_name,
       m.name as medication_name,
       pr.appointment
from prescribes pr
join patient pa on pr.patient =pa.ssn
join physician ph on pr.physician =ph.employeeid
join medication m on pr.medication =m.code
where pr.appointment is not null;
       
       
-- 11.  Write a query in SQL to count the number of available rooms for each block in each 
-- floor 
select blockfloor,blockcode,count(*) as available_rooms
from room
where unavailable ='f'
group by blockfloor,blockcode;

-- 12. Write a query in SQL to find out the floor where the minimum no of rooms are available.
select blockfloor, count(*) as available_rooms
from room
where unavailable ='f'
group by blockfloor
order by available_rooms asc
limit 1;

-- 13. Write a query in SQL to obtain the name of the patients, their block, floor, and room 
-- number where they are admitted 
select pa.name as patient_name,
       r.blockfloor,
       r.blockcode,
       s.roomnumber
from stay s
join patient pa on s.patient =pa.ssn
join room r on s.roomnumber = r.roomnumber;

-- 14. Write a query in SQL to obtain the name and position of all physicians who completed a 
-- medical procedure with certification after the date of expiration of their certificate.
select  ph.name,ph.position
from undergoes u
join trained_in t on  u.physicianassist = t.physician
                 and u.procedure_id = t.treatment
join physician ph on u.physicianassist = ph.employeeid
where  str_to_date(u.date,'%d/%m/%Y') >
      str_to_date(t.certificationexpires,'%d/%m/%Y');

-- 15. Write a query in SQL to obtain the name of all those physicians who completed a 
-- medical procedure with certification after the date of expiration of their certificate, their 
-- position, procedure they have done, date of procedure, name of the patient on which the 
-- procedure had been applied and the date when the certification expired.
select ph.name as physician_name,ph.position,
       pr.name as procedure_name,
       u.date as procedure_date,
       pa.name as patient_name,
       t.certificationexpires as certificate_expired_on
from undergoes u
join trained_in t on u.physicianassist =t.physician
                  and u.procedure_id = t.treatment
join physician ph on u.physicianassist = ph.employeeid
join patient pa on u.patient =pa.ssn
join procedures pr on u.procedure_id =pr.code
where str_to_date(u.date,'%d/%m/%Y') >
      str_to_date(t.certificationexpires ,'%d/%m/%Y');
       