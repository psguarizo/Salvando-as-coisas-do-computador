drop database if exists livraria;

create database livraria;

use livraria;

create table autor (
    id_autor int primary key not null auto_increment,
    nome varchar(100) not null,
    nacionalidade varchar(50) not null,
    data_nascimento date not null
);

create table livro (
    id_livro int primary key not null auto_increment,
    id_autor int not null,
    titulo varchar(150) not null,
    isbn varchar(20) not null,
    ano_publicacao int not null,
    preco decimal(10,2) not null,
    estoque int not null
);

create table cliente (
    id_cliente int primary key not null auto_increment,
    nome varchar(100) not null,
    cpf varchar(14) not null,
    email varchar(100) not null,
    telefone varchar(20) not null,
    endereco varchar(200) not null
);

create table venda (
    id_venda int primary key not null auto_increment,
    id_cliente int not null,
    data_venda date not null default (curdate()),
    forma_pagamento varchar(30) not null,
    valor_total decimal(10,2) not null
);

create table item_venda (
    id_item_venda int primary key not null auto_increment,
    id_venda int not null,
    id_livro int not null,
    quantidade int not null,
    preco_unitario decimal(10,2) not null,
    subtotal decimal(10,2) not null
);

alter table livro
add constraint fk_livro_autor
foreign key (id_autor)
references autor(id_autor);

alter table venda
add constraint fk_venda_cliente
foreign key (id_cliente)
references cliente(id_cliente);

alter table item_venda
add constraint fk_item_venda_venda
foreign key (id_venda)
references venda(id_venda);

alter table item_venda
add constraint fk_item_venda_livro
foreign key (id_livro)
references livro(id_livro);

describe autor;
describe livro;
describe cliente;
describe venda;
describe item_venda;

show tables;