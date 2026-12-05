create database encomenda;
use encomenda;

create table entregadores(
	id_entregador int primary key auto_increment,
    nome_entregador varchar(30),
    cnh varchar(20)

);
create table pacotes(
	id_pacote int primary key auto_increment,
    codigo_rastreio varchar(30),
    peso_kg float,
    id_entregador int,
    endereco_destino varchar(40),
    foreign key (id_entregador)
    references entregadores(id_entregador)
);

insert into entregadores (nome_entregador,cnh) values
("João","a"),
("Mario","a");
insert into pacotes (codigo_rastreio,peso_kg,id_entregador,endereco_destino) values
("2457",23.54,1,"Rua São João"),
("8632",69.12,1,"Rua dos padres"),
("9231",98.04,2,"Bairro de São Bento"),
("0756",12.98,2,"Bairro do serrote");

select entregadores.id_entregador,
entregadores.nome_entregador,pacotes.id_pacote,
pacotes.codigo_rastreio from entregadores
inner join pacotes 
on entregadores.id_entregador = pacotes.id_entregador;