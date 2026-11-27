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

-- 5. Testar todas em SELECT

SELECT nome, preco, calcular_total (preco, 3) AS Total_5_Unidades
FROM produto; 

SELECT nome, pontos_fidelidade, classificando_fidelidade (pontos_fidelidade) AS Nível
FROM cliente;

SELECT CALCULAR_DESCONTO_BECCA(200.00, 1200) AS VALOR_DESCONTO;

