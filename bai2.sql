create database bai2;
use bai2;

create table Patients (
    Patient_ID int auto_increment primary key,
    Full_Name varchar(100),
    Age int,
    Phone varchar(15),
    Room_Number varchar(10),
    Address varchar(255)
);

delimiter $$

create procedure insert_patients()
begin
    declare i int default 1;

    while i <= 500000 do
        insert into Patients (Full_Name, Age, Phone, Room_Number, Address)
        values (
            concat('Patient_', i),
            floor(rand() * 100),
            concat('09', floor(10000000 + rand() * 89999999)),
            concat('R', floor(1 + rand() * 100)),
            concat('Address_', i)
        );

        set i = i + 1;
    end while;
end$$

delimiter ;

call insert_patients();

select * from Patients
where Phone = '0912345678';

create index idx_phone on Patients(Phone);

select * from Patients
where Phone = '0912345678';