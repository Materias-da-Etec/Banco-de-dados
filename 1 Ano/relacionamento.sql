create database Etec;
use Etec;
create table curso
(
	id int primary key,	
    nome varchar(45),
    modalidade enum("integral","noturno")
);
create table aluno
(
	id int primary key,
    nome varchar(45),
    nascimento date,
    cod_curso int,
    constraint fk_aluno_curso  -- nome do relacionamento
    foreign key(cod_curso)
    references curso(id)
);

describe curso; -- descreve como foi criado
insert into curso values
(10,"DS","integral"),
(20,"log","noturno"),
(30,"ADM","integral");

insert into aluno values 
(100,"Jão Maria","2000-10-12",10),
(200,"Maria joão","1990-10-23",20),
(300,"José","1979-10-27",30);

select curso.nome,curso.modalidade,aluno.nome,aluno.nascimento from curso as C,aluno as A where aluno.cod_curso = curso.id;
drop database Etec;
select * from curso;





create table aluno
(
	ra int primary key,
    nome varchar(45),
    email varchar(55)
    
);

create table turma
(
	id int primary key,
    ra_aluno int,
    cod_curso int

);

create table curso
(
	cod int primary key,
    nome varchar(55),
    modalidade enum ("manhã","tarde","noite","integral") default "integral"
    
);
-- add chave estrangeira turma -> aluno
alter table turma
add constraint fk_ra_aluno
foreign key(ra_aluno) references aluno(ra);
-- add chave estrangeira turma -> curso
alter table turma
add constraint fk_cod_curso
foreign key(cod_curso) references curso(cod);

describe aluno;

insert into curso(cod,nome)values
(100,"DS"),
(200,"ADM");


insert into aluno values 
(1,"maria","maria123@gmail.com"),
(2,"joão","joao123@gmail.com");


insert into turma values
(10,1,100),
(11,1,200),
(12,2,200);
select * from aluno,turma,curso where aluno.ra= turma.ra_aluno and turma.cod_curso = curso.cod;
select aluno.nome, curso.nome 
from curso, aluno,turma where aluno.ra = turma.ra_aluno and turma.cod_curso = curso.cod;