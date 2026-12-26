drop table if exists game_tags cascade;

create table game_tags (
	tags_id char(5) not null,
	game_id char(5) not null,
	primary key(tags_id, game_id),
	foreign key(tags_id) references tags(tag_id) on update cascade on delete cascade,
	foreign key(game_id) references game(g_id) on update cascade on delete cascade
);

insert into game_tags values
('TG001', 'G0001'),
('TG001', 'G0005'),
('TG001', 'G0006'),
('TG001', 'G0003'),
('TG004', 'G0003'),
('TG005', 'G0002'),
('TG005', 'G0004');

select * from game_tags;