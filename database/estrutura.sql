CREATE TABLE produtos (
    id_produto INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    descricao VARCHAR(150) NOT NULL,
    codigo_barras VARCHAR(50),
    unidade VARCHAR(10) NOT NULL,
    quantidade NUMERIC(15,3) DEFAULT 0,
    preco_custo NUMERIC(15,2) DEFAULT 0,
    preco_venda NUMERIC(15,2) DEFAULT 0,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE movimentacoes (
    id_movimentacao INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_produto INTEGER NOT NULL,
    tipo_movimentacao VARCHAR(10) NOT NULL,
    quantidade NUMERIC(15,3) NOT NULL,
    data_movimentacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    observacao VARCHAR(255),
    CONSTRAINT fk_movimentacoes_produtos
        FOREIGN KEY (id_produto)
        REFERENCES produtos(id_produto),
    CONSTRAINT chk_tipo_movimentacao
        CHECK (tipo_movimentacao IN ('ENTRADA', 'SAIDA')),
    CONSTRAINT chk_quantidade_movimentacao
        CHECK (quantidade > 0)
);