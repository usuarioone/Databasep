--Evento
CREATE database 
create table produto(
	id serial primary key,
	nome varchar (30),
	preco numeric(5,2),
	--categoria
	quantidade int,
	cor varchar (20),
	tamanho varchar (3),
);
create table estoque(
	id serial primary key,
	nome varchar(30),
);
create table cliente(
id serial primary key,
nome_completo varchar(50),
email varchar(14),

);
create table venda(
data_hora timestamp
forma_pagamento varchar(10),

);
create table atendente(
id serial primary key,
nome varchar(100),
cpf char(11)
);