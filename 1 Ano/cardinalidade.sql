create database Matrimonio;
use Matrimonio;
create table marido(
	cpfMarido int primary key,
    nome varchar(25),
    nascimento date,
    nacionalidade varchar(10),
    cpfEsposa int ,
		foreign key (cpfEsposa) 
        references esposa(cpfEsposa)
    
    
);
create table esposa(
	cpfEsposa int primary key, 
    nome varchar(25),
    nascimento date,
    nacionalidade varchar(10)

);
drop table marido;
drop table esposa;
drop database Matrimonio;
