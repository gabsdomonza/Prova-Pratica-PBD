CREATE DATABASE loja_eletrodomesticos;
USE loja_eletrodomesticos;

CREATE TABLE Vendedores (
    id_vendedor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    data_contratacao DATE NOT NULL,
    percentual_comissao DECIMAL(5,2) NOT NULL -- Ex: 5.00 para 5%
);

CREATE TABLE Produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(150) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco_custo DECIMAL(10,2) NOT NULL,
    preco_venda DECIMAL(10,2) NOT NULL,
    quantidade_estoque INT NOT NULL DEFAULT 0
);

CREATE TABLE Vendas (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    id_vendedor INT NOT NULL,
    data_venda DATETIME DEFAULT CURRENT_TIMESTAMP,
    valor_total DECIMAL(10,2) NOT NULL,
    comissao_calculada DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_vendedor) REFERENCES Vendedores(id_vendedor)
);

CREATE TABLE Itens_Venda (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_venda) REFERENCES Vendas(id_venda) ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES Produtos(id_produto)
);

CREATE TABLE Comissoes_Vendedores (
    id_comissao INT AUTO_INCREMENT PRIMARY KEY,
    id_vendedor INT NOT NULL,
    id_venda INT NOT NULL,
    valor_venda DECIMAL(10,2) NOT NULL,
    valor_comissao DECIMAL(10,2) NOT NULL,
    status_pagamento ENUM('Pendente', 'Pago') DEFAULT 'Pendente',
    data_processamento DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_vendedor) REFERENCES Vendedores(id_vendedor),
    FOREIGN KEY (id_venda) REFERENCES Vendas(id_venda) ON DELETE CASCADE
);
