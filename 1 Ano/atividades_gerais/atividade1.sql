create database loja;
use loja;
 create table editora(
	id_editora int primary key auto_increment,
    nome_editora varchar(40),
    cnpj varchar(20)
 
 );
 
 create table livros(
	id_livro int primary key auto_increment,
    titulo varchar(30),
    isbn varchar(30),
    preco float,
    id_editora int,
    foreign key (id_editora)
    references editora(id_editora)
 );
 
 insert into editora (nome_editora,cnpj) values
 ("Livro bom","9999999"),
 ("Ler é prazer","9999999");
 
 insert into livros (titulo,isbn,preco,id_editora) values 
 ("Biblioteca da meia noite","99",53.65,1),
 ("Biografia de Tesla","99",45.98,1),
 ("Segunda guerra","99",34.98,2),
 ("Dom quixote","99",87.34,2);
 
 select livros.titulo, editora.nome_editora,livros.preco from livros inner join editora on livros.id_editora = editora.id_editora;
 
drop database loja;