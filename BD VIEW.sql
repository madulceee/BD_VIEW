create database Bd_View;
use Bd_View;

create table funcionarios(
	cod integer primary key auto_increment,
    nome varchar(255),
    especialidade varchar(255)
);
insert into funcionarios (nome,especialidade)
values ('Maria', 'Marketing'),
	   ('Joao', 'RH'),
       ('Dulce', 'Produção'),
       ('Mariana', 'Vendas'),
       ('Paulo', 'TI');

create table dependentes(
	cod integer primary key auto_increment,
    nome varchar(255),
    cod_func int not null,
    foreign key (cod_func) references funcionarios(cod)
);
insert into dependentes (nome,cod_func)
values ('Maria', 2),
	   ('Joao', 3),
       ('Dulce', 3),
       ('Mariana', 4),
       ('Paulo', 1);
       
select * from funcionarios;
select * from dependentes;

#-----------------------------------------------------------------------------------------

CREATE VIEW VW_LISTA_FUNCIONARIO AS
SELECT COD, NOME, ESPECIALIDADE
FROM FUNCIONARIOS;

#EXECUTANDO O VIEW
SELECT * FROM VW_LISTA_FUNCIONARIO;

CREATE VIEW VW_LISTA_DEPENDENTES AS
SELECT NOME, COD_FUNC
FROM DEPENDENTES;

SELECT * FROM VW_LISTA_DEPENDENTES;

CREATE VIEW VW_FUNCIONARIO_SEM_ESPECIALIDADE AS 
SELECT COD, NOME
FROM FUNCIONARIOS;

SELECT * FROM VW_FUNCIONARIO_SEM_ESPECIALIDADE;


CREATE VIEW VW_FUNCIONARIO_POR_LETRA_A AS
SELECT COD, NOME, ESPECIALIDADE
FROM FUNCIONARIOS
WHERE NOME LIKE 'A%';

SELECT * FROM VW_FUNCIONARIO_POR_LETRA_A;


CREATE VIEW VW_FUNCIONARIOS_DEPENDENTES AS
SELECT F.NOME AS NOME_FUNCIONARIOS, D.NOME AS NOME_DEPENDENTES
FROM FUNCIONARIOS F
INNER JOIN DEPENDENTES D
ON F.COD = D.COD_FUNC;

SELECT * FROM VW_FUNCIONARIOS_DEPENDENTES;