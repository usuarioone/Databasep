--Loja de roupas

create table produto(
	id serial primary key,
	nome varchar(30),
	preco numeric(5,2),
	quantidade int,
	cor varchar(20),
	tamanho varchar(3)
	);
	--foreign key
	alter table id_categoria add column produto int;
alter table categoria 
add foreign key (id_produto)
references venda(id);
--foreign key

--PRODUTO

insert into produto (nome, preco, quantidade, cor, tamanho, id_categoria)
values ('Camiseta Básica', 39.90, 100, 'Branca', 'M', 1);

insert into produto (nome, preco, quantidade, cor, tamanho, id_categoria)
values ('Calça Jeans', 129.90, 50, 'Azul', 'G', 1);

insert into produto (nome, preco, quantidade, cor, tamanho, id_categoria)
values ('Tênis Esportivo', 199.99, 30, 'Preto', '42', 3);

insert into produto (nome, preco, quantidade, cor, tamanho, id_categoria)
values ('Jaqueta Couro', 249.90, 20, 'Marrom', 'GG',4);

insert into produto (nome, preco, quantidade, cor, tamanho, id_categoria)
values ('Boné Estilizado', 59.90, 75, 'Vermelho', 'U',5);
 


create table categoria(
	id serial primary key,
	nome varchar(30)
);
--CATEGORIA

insert into categoria (nome) values  ('Roupas');
insert into categoria (nome) values  ('Calçados');
insert into categoria (nome) values  ('Acessórios');
insert into categoria (nome) values  ('Esporte');
insert into categoria (nome) values  ('Inverno');



create table cliente(
	id serial primary key,
	nome varchar(100),
	email varchar(50),
	telefone varchar(14)
);
--Cliente

insert into cliente (nome, email, telefone)
values ('ana carolina silva', 'ana.silva@gmail.com', '(11)91234-5678');

insert into cliente (nome, email, telefone)
values ('bruno andrade', 'bruno.andrade@yahoo.com', '(21)99876-5432');

insert into cliente (nome, email, telefone)
values ('camila rocha', 'camila.rocha@outlook.com', '(31)98765-4321');

insert into cliente (nome, email, telefone)
values ('diego martins', 'diegom@empresa.com.br', '(41)97654-3210');

insert into cliente (nome, email, telefone)
values ('eduarda lima', 'eduarda.lima@hotmail.com', '(51)96543-2109');



create table atendente(
    id serial primary key,
	nome varchar(100),
	cpf char(11)


);
--ATENDENTE

insert into atendente (nome, cpf)
values ('lucas ferreira', '12345678901');

insert into atendente (nome, cpf)
values ('juliana santos', '23456789012');

insert into atendente (nome, cpf)
values ('marcos oliveira', '34567890123');

insert into atendente (nome, cpf)
values ('aline costa', '45678901234');

insert into atendente (nome, cpf)
values ('rodrigo almeida', '56789012345');


create table venda(
	id serial primary key,
	data_hora timestamp,
	forma_pagamento varchar(10)
	);
	
	--VENDA

insert into venda (data_hora, forma_pagamento, id_cliente, id_atendente, id_produto) 
 values ('2025-10-21 14:30:00', 'Cartão', 2,1,3),
        ('2025-10-20 10:15:00', 'Dinheiro',4,5,3),
        ('2025-10-19 18:45:00', 'Pix', 5,4,1),
        ('2025-10-18 12:00:00', 'Cartão', 1,2,3),
        ('2025-10-17 16:20:00', 'Boleto', 3,2,5);
	
	
	


alter table  produto add column id_categoria int;

alter table produto
add foreign key (id_categoria)
references categoria(id);


alter table venda add column id_atendente int;

alter table venda
add foreign key (id_atendente)
references atendente(id);


alter table venda add column id_produto int;

alter table venda
add foreign key (id_produto)
references produto(id);

alter table venda add column id_cliente int;

alter table venda
add foreign key (id_cliente)
references cliente(id);
--select
select * from produto;
select nome, preco from produto;
select nome, email from cliente;
select nome from atendente;
select data_hora, forma_pagamento from venda;

--where
select * from produto where preco > 100;
select * from cliente where telefone like '(11)%';
select * from venda where forma_pagamento = 'cartão';
select * from produto where cor = 'preto';
select * from atendente where nome like '%silva%';

--order by
select * from produto order by preco desc;
select * from cliente order by nome asc;
select * from venda order by data_hora desc;

--and or
select * from produto where cor = 'branca' and tamanho = 'm';
select * from cliente where telefone like '(11)%' or telefone like '(21)%';
select * from venda where forma_pagamento = 'cartão' and data_hora > '2025-10-18';

--count
select count(*) from produto;
select count(*) from venda where forma_pagamento = 'cartão';
select id_cliente, count(*) from venda group by id_cliente;

--like
select * from produto where nome like 'camiseta%';
select * from cliente where email like '%gmail.com';
select * from atendente where nome like '%ferreira';
select * from produto where cor like 'v%';
select * from cliente where nome like '%silva%';

--inner joy
select v.id, v.data_hora, c.nome as cliente
from venda v
inner join cliente c on v.id_cliente = c.id;

select vp.id_venda, p.nome as produto, vp.quantidade
from venda_produto vp
inner join produto p on vp.id_produto = p.id;

select v.id, v.data_hora, a.nome as atendente, c.nome as cliente
from venda v
inner join atendente a on v.id_atendente = a.id
inner join cliente c on v.id_cliente = c.id;

select p.nome, c.nome as categoria
from produto p
inner join categoria c on p.id_categoria = c.id;

select v.id, p.nome as produto, vp.quantidade
from venda v
inner join produto vp on v.id = vp.id_venda
inner join produto p on vp.id_produto = p.id;

--view
create view view_vendas_clientes as
select v.id, v.data_hora, c.nome as cliente, v.forma_pagamento
from venda v
inner join cliente c on v.id_cliente = c.id;

create view view_produtos_categoria as
select p.nome as produto, c.nome as categoria, p.preco
from produto p
inner join categoria c on p.id_categoria = c.id;

create view view_atendentes_vendas as
select a.nome as atendente, count(v.id) as total_vendas
from atendente a
left join venda v on a.id = v.id_atendente
group by a.nome;

create view view_vendas_produtos as
select v.id as venda_id, p.nome as produto, vp.quantidade
from venda v
inner join venda_produto vp on v.id = vp.id_venda
inner join produto p on vp.id_produto = p.id;

create view view_clientes_com_mais_compras as
select c.nome, count(v.id) as total_compras
from cliente c
inner join venda v on c.id = v.id_cliente
group by c.nome
order by total_compras desc;
