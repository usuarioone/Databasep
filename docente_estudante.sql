create database escola;

--Planilha/Tabela: Estudante
create table estudante(
	id serial primary key, --coluna de identificação
	nome varchar(100), --tamanho é variável
	matricula char(10), --tamanho é fixo
	curso varchar(50),
	login varchar(20),
	senha varchar(15),
	data_nascimento date --recebe datas no formato yyyy-MM-dd
);

--Planilha/Tabela: Docente
create table docente(
	id serial primary key,
	nome varchar(100),
	matricula char(7),
	unidade_curricular varchar(20),
	login varchar(20)
);

alter table estudante add column id_docente int;
alter table estudante drop column id_docente;

alter table estudante
add foreign key (id_docente)
references docente(id); 

alter table docente add column senha varchar(20);

insert into docente(nome, matricula, unidade_curricular, login, senha)
values('Débora', '13040-0','Banco de Dados', 'ddsouza', '123456'),
('Carlos', '21345-8', 'React', 'carlos', '456231'),
('Felippe', '45785-6', 'Redes', 'felippe', '789554'),
('Roni', '12565-6', 'Logica de prog.', 'roni', '444455'),
('Pedro', '22231-6', 'Infraestrutura', 'pedro', '001222');

insert into estudante(nome, matricula, curso, login, senha, data_nascimeto, id_docente)
values('Lucas', '3029-5', 'ingles', 'lucakk', '107238', '2009-07-13', 1),
('Renata', '0293-1', 'matematica', 'renatinha', '300920', '2005-08-12', 3),
('Mateus', '2002-1', 'computacao', 'mateusss', '340921', '1998-04-01', 5),
('Samuel', '9786-2', 'mecanica', 'samuelgamer', '600800', '2003-05-19', 4),
('Gustavo', '1082-3', 'administracao', 'guxtkk', '018300', '1996-02-15', 2);


insert into estudante(nome, matricula, curso, login, senha, data_nascimeto, id_docente)
values('Mauro', '2000-5', 'teologia', 'oruam', '203947', '2001-07-12', 2),
('Vitor', '3000-1', 'engenharia', 'vitinho', '283621', '2000-08-14', 1),
('Sergio', '2000-2', 'espanhol', 'serginho', '00266', '1991-04-01', 3),
('Robson', '4000-4', 'economia', 'robsinho', '018352', '2002-05-19', 5),
('Naruto', '5000-3', 'robotica', 'narutinho', '124272', '1993-02-15', 4);





--seleciona as colunas nome e matricula da tabela docente
select nome, matricula from docente;

--seleciona todas as colunas da tabela docente
select * from docente;

--selecione somenete a coluna da tabela docente
select nome from docente;

--seleciona todas as colunas da tabela docente onde a unidade é igual a Banco
select * from docente where unidade_curricular ='Banco%';

--seleciona todas as colunas da tabele docente onde a unidade_curricular começa com R
select * from docente where unidade_curricular like 'R%';

--seleciona todas as colunas da tabela docente onde a data de nascimento é igual a 1
select * from estudante  where data_nascimeto = '1990-09-05';

--seleciona todas as colunas na tabela docente onde a unidade curricular termina com a letra a
select * from docente where unidade_curricular like '%a';

--seleciona todas as colunas na tabela docente onde a unidade curricular tem a letra a no meio do nome
select * from docente d where d.unidade_curricular like '%a%';

--seleciona o nome do estudante e o nome do docente
select 
       d.nome as "Nome do docente",
       e.nome as "Nome do Estudante"
      
from estudante 
inner join docente d on d.id = e.id_docente;























