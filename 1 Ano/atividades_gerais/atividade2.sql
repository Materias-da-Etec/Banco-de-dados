create database fabrica;
use fabrica;
create table areas(
	id_area int primary key auto_increment,
    nome_area varchar(30),
    nivel_seguranca int
);

create table sensores(
	id_sensor int primary key auto_increment,
    modelo_sensor varchar(30),
    numero_serie int,
    id_area int unique,
    foreign key (id_area)
    references areas(id_area)

);
insert into areas (nome_area,nivel_seguranca) values
("Térreo",8),
("últio andar",6),
("Corredor",7);

truncate sensores;

insert into sensores (modelo_sensor,numero_serie,id_area) values
("11X",3452,1),
("66 pro",4672,2),
("17Y",2890,3);

select * from areas;
describe areas;
describe sensores;
select sensores.numero_serie,sensores.id_sensor,areas.nome_area,areas.id_area from sensores inner join areas on sensores.id_area = areas.id_area;