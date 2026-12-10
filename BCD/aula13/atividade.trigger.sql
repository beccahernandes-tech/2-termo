-- ATIVIDADE AMPLIADA - AULAS 14 E 15

-- 1. Function calcular_total_item
DELIMITER $$
CREATE FUNCTION calcular_total
(p_preco DECIMAL(10,2), p_quantidade INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN p_preco * p_quantidade;
END $$
DELIMITER;

SELECT nome, preco, calcular_total (preco, 3) AS Total_5_Unidades
FROM produto; 


-- 2. Function classificar_fidelidade
DELIMITER $$
CREATE FUNCTION classificando_fidelidade
(p_pontos INT)
RETURNS varchar (20)
DETERMINISTIC
BEGIN
    IF p_pontos >= 200 THEN
        RETURN 'OURO';
    ELSEIF p_pontos >= 200 THEN
        RETURN 'PRATA';
    ELSE
        RETURN 'BRONZE';
    END IF;
END $$
DELIMITER ;
SELECT nome, pontos_fidelidade, classificando_fidelidade (pontos_fidelidade) AS Nível
FROM cliente;

-- 3. Function calcular_desconto
DELIMITER $$
CREATE FUNCTION calcular_desconto_becca
(
    p_valor DECIMAL(10,2),
    p_pontos INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_percentual DECIMAL (5,2);
    IF p_pontos >= 500 THEN
        SET v_percentual = 0.10;
    ELSEIF p_pontos >= 250 THEN
        SET v_percentual = 0.05;
    ELSE
        SET v_percentual = 0;
    END IF;
    RETURN p_valor * p_percentual;
END $$

SELECT CALCULAR_DESCONTO_BECCA(200.00, 1200) AS VALOR_DESCONTO;
DELIMITER;


-- 4. Function situacao_estoque
CREATE FUNCTION situacao_estoque(
    P_QUANTIDADE INT 
)

RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF P_QUANTIDADE = 0 THEN
        RETURN 'SEM ESTOQUE';
    ELSEIF P_QUANTIDADE <= 10 THEN
        RETURN 'ESTOQUE BAIXO'
    ELSE
        RETURN 'ESTOQUE NORMAL'
    END IF;
END $$

DELIMITER;

-- EXEMPLO GABRIEL 
SELECT E.ID_PRODUTO, P.NOME AS PRODUTO, E.QUANTIDADE, SITUACAO_ESTOQUE(E.QUANTIDADE) AS STATUS_ESTOQUE FROM ESTOQUE AS E 
INNER JOIN PRODUTO AS P
ON E.ID_PRODUTO =P.ID_PRODUTO
ORDER BY ID_PRODUTO; 

-- 5. Testar todas em SELECT

SELECT nome, preco, calcular_total (preco, 3) AS Total_5_Unidades
FROM produto; 

SELECT nome, pontos_fidelidade, classificando_fidelidade (pontos_fidelidade) AS Nível
FROM cliente;

SELECT CALCULAR_DESCONTO_BECCA(200.00, 1200) AS VALOR_DESCONTO;

-- 6. Criar auditoria_preco

CREATE TABLE AUDITORIA_PRECO_2 (
    id INT AUTO_INCREMENT PRIMARY KEY 
    ID_PRODUTO INT,
    PRECO_ANTIGO DECIMAL(10,2),
    PRECO_NOVO DECIMAL(10,2),
    DATA_ALTERACAO DATETIME
);

DELIMITER; 
-- 7. Trigger AFTER UPDATE de preço
DELIMITER $$
CREATE TRIGGER ATUALIZAR_PRECO
AFTER UPDATE ON produtos
FOR EACH ROW
BEGIN
    IF OLD.preco <> NEW.preco THEN
        INSERT INTO AUDITORIA_PRECO
        (id_produto, preco_antigo, preco_novo, data_alteracao)
        VALUES
        (OLD.id_produto, OLD.preco, NEW.preco, NOW());
    END IF;
END $$
DELIMITER ;
-- 8. Trigger BEFORE UPDATE impedindo estoque negativo
DELIMITER $$
CREATE TRIGGER TRG_PRODUTO_BEFORE_INSERT
BEFORE INSERT ON PRODUTO
FOR EACH ROW
BEGIN
    IF NEW.PRECO <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'PRECO DEVE SER MAIOR QUE ZERO';
    END IF;
END $$
DELIMITER ;
SELECT * FROM PRODUTO;
INSERT INTO PRODUTO (ID_CATEGORIA, NOME, PRECO, ATIVO) VALUES (1, 'CAFÉ AMERICANO', -6.00, TRUE);

-- 9. Criar log_exclusao_produto
CREATE TABLE LOG_EXCLUSAO_PRODUTO
(
    ID_LOG INT AUTO_INCREMENT,
    ID_PRODUTO INT,
    NOME_PRODUTO VARCHAR(120),
    EXCLUIDO_EM DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_ID_LOG PRIMARY KEY (ID_LOG),
    CONSTRAINT FK_PRODUTO_ID FOREIGN KEY (ID_PRODUTO) REFERENCES PRODUTO (ID_PRODUTO)
);
-- 10. Trigger AFTER DELETE
DELIMITER $$
CREATE TRIGGER TRG_PRODUTO_AFTER_DELETE
AFTER DELETE ON PRODUTO
FOR EACH ROW 
BEGIN
    INSERT INTO LOG_EXCLUSAO_PRODUTO(ID_PRODUTO, NOME_PRODUTO)
    VALUES (OLD.ID_PRODUTO, OLD.NOME);
END $$
DELIMITER ;

-- 11. Demonstrar operação bloqueada
UPDATE produtoS
SET estoque = -5
WHERE id_produto = 1;
-- 12. Demonstrar histórico gerado automaticamente
UPDATE produtos
SET preco = 50.00
WHERE id_produto = 1;
-- 13. SHOW TRIGGERS
SHOW TRIGGERS;
-- 14. SHOW CREATE TRIGGER
SHOW CREATE TRIGGERS BABY_TRIGGER;
-- 15. Explique: Function x Procedure x View x Trigger

-- VIEW; SELECT ... FROM VIEW - CONSULTA REUTILIZAVEL - VW_PEDIDOS_ABERTOS
-- PROCEDURE: CALL ... - PROCESSO COM VÁRIAS ETAPAS - REGISTRAR_PEDIDO
-- FUNCTION: DENTRO DA EXPRESSÃO / SELECT - CALCULO OU CLASSIFICAÇÃO - CALCULAR_DESCONTO

-- 16. Cite 3 regras em que CHECK/UNIQUE/FK seriam melhores que Trigger

-- CHECK: impedir que o preço de um produto seja menor que zero.
-- UNIQUE: impedir que dois produtos tenham o mesmo código de identificação.
-- FK: impedir que uma venda seja registrada com um ID de cliente que não existe.


