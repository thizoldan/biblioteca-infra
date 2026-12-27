CREATE TABLE livros (
    id UUID PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    emprestado BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE usuarios (
    id UUID PRIMARY KEY,
    nome VARCHAR(200) NOT NULL
);

CREATE TABLE emprestimos (
    id UUID PRIMARY KEY,
    livro_id UUID NOT NULL REFERENCES livros(id),
    usuario_id UUID NOT NULL REFERENCES usuarios(id),
    data_emprestimo TIMESTAMP NOT NULL,
    data_devolucao TIMESTAMP
);