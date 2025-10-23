create database escola;
-- planilha/Clinica veterinaria
create table animal(
	id serial primary key,
	nome varchar(100),
	especie varchar(20),
	raca varchar(20),
	idade int,
	infos_medicas text,
);

create table dono(
	id serial primary key,
	nome_completo varchar
	cpf char(11),
	telefone varchar(14),
	--endereco,
	obs_medicas text
);
create table consulta(
	id serial primary key,
	nome varchar(100),
	crmv char(13),
	especializacao text,
	jornada_diarias_horas int
);
create table endereco(
	id serial primary key,
	cep char(9),
	logradouro varchar(100),
	localidade(50),
	comlemento varchar(255),
	numero int,
	bairro varchar(50),
	uf char(2),
	referencia varchar(255)

);
