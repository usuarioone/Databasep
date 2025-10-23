create database escola;
--Planilha/estudante: Estudante
create table estudante(
     id serial primary key, --coluna de indentificação
     nome varchar(100), --tamanho vaiável
     matricula char(10), --tamanho é fixo
     curso varchar(50),
     login varchar(20),
     senha varchar(15),
     data_nascimeto date --recebe datas no formato yyyy-mm-dd
);

--Planilha/Tabela: Docente
create table docente(
	id serial primary key,
	nome varchar(100),
	matricula char(7),
	unidade_curricular varchar(20),
	login varchar(20)
);

alter table estudante add column id_docente 
alter table estudante drop column id_docente;

alter table estudante 
add  foreign key(id_docente)
references docente(id);