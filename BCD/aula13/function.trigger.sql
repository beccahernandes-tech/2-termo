-- Active: 1788435082275@@127.0.0.1@3308@smartcoffee_procedures_becca
-- FUNCTION: Armazena uma rotina criada dentro do MySQL que recebe parâmetros,
-- executa uma lógica e devolve um valor com RETURN
-- Exemplos de utilização:
-- - Calculo de frete (valor do frete)
-- - Escola (classificar média com aprovado e reprovado)
-- - Financeiro (calcular juros - valor corrigido)
-- - Estoque (situação estoque - opções de checagem)

-- EX  : Estrutura básica
CREATE FUNCTION nome_funcao(parametro TIPO)
RETURNS TIPO_DE_RETORNO
DETERMINISTIC
BEGIN
    -- PROCESSAMENTO 
    RETURN VALOR;
END $$
DELIMITER ;
-- OBS: RETURNS: informa qual tipo será devolvido. RETURN informa o resultado devolvido

-- EX 1: TOTAL DE ITEM 

DELIMITER $$

CREATE FUNCTION calcular_total_item
(p_preco DECIMAL(10,2), p_quantidade INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN p_preco * p_quantidade;
END $$
DELIMITER;

-- OBS: AGORA A FUNÇÃO PODE SER USADA COMO SE FOSSE UMA FUNÇÃO NATIVA 
SELECT nome, preco, calcular_total_item(preco, 3) AS Total_3_Unidades
FROM produto; 

-- EX 2: COM DECISÃO - BASE EM FIDELIDADE 
DELIMITER $$
CREATE FUNCTION classificar_fidelidade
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

SELECT nome, pontos_fidelidade, classificar_fidelidade (pontos_fidelidade) AS Nível
FROM cliente;

-- EX 3: EXEMPLO COM VARIÁVEL LOCAL 

DELIMITER $$
CREATE FUNCTION calcular_desconto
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
    ELSEIF p_pontos >= 200 THEN
        SET v_percentual = 0.05;
    ELSE
        SET v_percentual = 0;
    END IF;
    RETURN p_valor * p_percentual;
END $$

DELIMITER;

-- OBS: DETERMINISTIC?
-- UMA FUNÇÃO MARCADA COMO DETERMINISTIC DECLARA QUE, PARA OS MESMOS VALORES DE ENTRADA, O RESULTADO SERÁ O MESMO.

-- COMPARAÇÕES ENTRE FUNCTION x PROCEDURE x VIEW
-- VIEW; SELECT ... FROM VIEW - CONSULTA REUTILIZAVEL - VW_PEDIDOS_ABERTOS
-- PROCEDURE: CALL ... - PROCESSO COM VÁRIAS ETAPAS - REGISTRAR_PEDIDO
-- FUNCTION: DENTRO DA EXPRESSÃO / SELECT - CALCULO OU CLASSIFICAÇÃO - CALCULAR_DESCONTO

