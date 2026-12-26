drop table if exists tags cascade;

create table tags(
	tag_id char(5) not null primary key,
	tag_name varchar(50) not null,
	tag_descripti varchar(250) not null
);

insert into tags values
('TG001', 'Action', 'Fast-paced gameplay requiring quick reflexes and combat skills.'),
('TG002', 'Horror', 'Focuses on creating fear and tension through unsettling atmospheres and scares.'),
('TG003', 'Puzzle', 'Challenges players to solve problems and riddles using logic and critical thinking.'),
('TG004', 'RPG', 'Players assume character roles, developing skills and engaging in storytelling.'),
('TG005', 'Sports', 'Involves competitive gameplay based on real or fictional sports, emphasizing skill, strategy, and teamwork.');

select * from tags;