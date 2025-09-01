DROP DATABASE IF EXISTS BD_Pedidos;
CREATE DATABASE BD_Pedidos;
USE BD_Pedidos;

# Criar a Tabela de Pedidos
DROP TABLE IF EXISTS Pedidos; 

CREATE TABLE Pedidos
( 
  id_pedido int not null PRIMARY KEY,
  data_venda datetime not null,
  qtd_vendida decimal (20,2) not null default '0',
  preco_unit decimal (20,2) not null default '0'
);

INSERT INTO Pedidos
(id_pedido, data_venda, qtd_vendida, preco_unit)
VALUES
(1, '2024-05-06 20:30:35', '10', '8.50'),
(2, '2025-08-18 20:30:35', '100', '10.50'),
(3, '2022-05-20 20:30:35', '1', '234.80'),
(4, '2021-06-30 20:30:35', '5', '453.60'),
(5, '2020-01-02 20:30:35', '50', '234.50'),
(6, '2022-05-25 20:30:35', '1000', '45.90'),
(7, '2023-05-01 20:30:35', '345', '567.70'),
(8, '2024-05-28 20:30:35', '456', '234.00');

select * from pedidos;

# Criacao da funcao

delimiter less than b r divided by greater than c r e a t e f u n c t i o n c a l c u l a F a t u r a m e n t o left parenthesis p r e c o d e c i m a l left parenthesis 20 comma 2 right parenthesis comma q u a n t i d a d e i n t right parenthesis less than b r divided by greater than space r e t u r n s d e c i m a l left parenthesis 20 comma 2 right parenthesis d e t e r m i n i s t i c less than b r divided by greater than b e g i n less than b r divided by greater than space space r e t u r n p r e c o asterisk times q u a n t i d a d e semicolon less than b r divided by greater than e n d
delimiter ;

select calculaFaturamento(100, 10);
select calculaFaturamento(200, 10);

Select id_pedido, data_venda, qtd_vendida, 
preco_unit, 
calculaFaturamento(preco_unit, qtd_vendida) 
as faturamento_venda 
from pedidos;