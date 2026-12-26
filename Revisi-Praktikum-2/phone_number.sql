drop table if exists phone_number cascade;
create table phone_number (
	s_pnumber varchar(15) not null primary key,
	staff_id char(5) not null,
	foreign key (staff_id) references staff(s_id) on update cascade on delete cascade
);

drop table phone_number