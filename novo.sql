create database evento;

--Evento
create table dados_evento (
id serial primary key,
nome varchar(30),
descricao int

);
--Agenda
create table agenda (
id serial primary key,
data_inicio date,
data_fim date

);
--Pessoa
create table pessoa (
id serial primary key,
nome varchar(50),
cpf char(11)

);

alter table agenda add column id_evento int;

alter table agenda
add foreign key (id_evento)
references evento(id);

alter table evento add column id_pessoa int;

alter table evento
add foreign key (id_pessoa)
references pessoa(id);

insert into dados_evento(nome,descricao);  
values('Evento sobre I.A', 'I.A')
("pizzaria, melhor da cidade')
('restaurante, resturante sem balanca')
('hamburgueria, mate sua fome')
('sushi, nivel japao')
('churrascaria, carne de primeira');

insert into agenda(data_inicio, data_fim) 
 values('2025-11-01 ', '2025-11-01 ')
 ('2025-11-02 ', '2025-11-02 ')
 ('2025-11-03 ', '2025-11-03 ')
 ('2025-11-04 ', '2025-11-04 ')
 ('2025-11-05 ', '2025-11-05 ');

insert into pessoa(nome, cpf);

('Ana Silva', '123.456.789-00')
('Carlos Oliveira', '987.654.321-11')
('Beatriz Santos', '456.123.789-22')
('João Pereira', '789.456.123-33')
('Mariana Costa', '321.654.987-44');

--select 1
select nome from pessoa;
--select 2
select nome from dados_evento;
--select 3
select data_inicio from agenda;
--select/from/where 1
select * from pessoa where nome = 'Ana Silva';
--select/from/where 2
select * from agenda where data_inicio = '2025-11-04';
--select/from/where 3
select * from dados_evento where nome = 'sushi';
--order by
select nome
from pessoa
order by nome asc; --está mudando a forma de decrescente para crescente
--and
select *
from dados_evento
where nome = 'I.A' and descricao like 'Evento s%';
--count
select count (*)
from pessoa;
--like 1
select * from pessoa where nome like 'J%';
--like 2
select * from dados_evento where nome like 'I.%';
--inner join
select d.nome as "Mariana Costa", b.nome as "restaurante"
from pessoa d
inner join dados_evento b on b.id = d.id;
--views 1
create view eventos_desc as
select pizzaria, melhor da cidade 
from dados_evento
where nome = 'I.A';
--views 2
create view pessoa_desc as
select nome, cpf
from pessoa
where nome = 'Ana Silva';
--views 3
create view agenda_desc as
select data_inicio, data_fim
from agenda
where data_inicio = '2025-11-05';






























.

