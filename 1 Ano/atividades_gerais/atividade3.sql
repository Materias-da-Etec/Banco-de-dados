create database studio;
use studio;
create table musicas(
	id_musica int primary key auto_increment,
    titulo_musica varchar(30),
    duracao int

);

create table playlist(
	id_playlist int primary key auto_increment,
    nome_playlist varchar(30),
    data_criacao date
);

create table play_musica(
	id_playlist int,
    id_musica int,
    foreign key (id_playlist)
    references playlist(id_playlist),
    
    foreign key (id_musica)
    references musicas(id_musica)
);

insert into playlist (nome_playlist,data_criacao) values
("rocks","2021/10/23"),
("pops","2020/04/29"),
("sambas","2017/02/20");

insert into musicas (titulo_musica,duracao) values
("musica1",5),
("musica2",6),
("musica3",8);

insert into play_musica values
(1,1),
(1,2),
(1,3),
(2,1),
(2,2),
(3,3);
describe musicas;
select * from play_musica;
select * from musicas;
select * from playlist;

SELECT
    p.nome_playlist,
    m.titulo_musica
FROM play_musica pm
INNER JOIN playlist p
    ON pm.id_playlist = p.id_playlist
INNER JOIN musicas m
    ON pm.id_musica = m.id_musica;

truncate play_musica;