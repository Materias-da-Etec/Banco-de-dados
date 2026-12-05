CREATE DATABASE industria;
USE industria;

CREATE TABLE pecas(
    id_peca INT PRIMARY KEY AUTO_INCREMENT,
    nome_peca VARCHAR(30),
    codigo_fabricacao VARCHAR(30),
    peso FLOAT,

    id_peca_pai INT,

    FOREIGN KEY (id_peca_pai)
        REFERENCES pecas(id_peca)
);

INSERT INTO pecas
(nome_peca, codigo_fabricacao, peso, id_peca_pai)
VALUES
('Motor', 'M001', 150.5, NULL);

INSERT INTO pecas
(nome_peca, codigo_fabricacao, peso, id_peca_pai)
VALUES
('Pistão', 'P001', 2.5, 1),
('Virabrequim', 'V001', 8.0, 1),
('Válvula', 'VA001', 0.5, 1);

SELECT
    filha.nome_peca AS subpeca,
    pai.nome_peca AS peca_pai
FROM pecas filha
INNER JOIN pecas pai
ON filha.id_peca_pai = pai.id_peca;



