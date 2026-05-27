DELIMITER $$

CREATE PROCEDURE sp_calcular_e_inserir_comissao (
    IN p_id_venda INT,
    IN p_percentual_comissao DECIMAL(5,2)
)
BEGIN
    DECLARE v_id_vendedor INT;
    DECLARE v_valor_total DECIMAL(10,2);
    DECLARE v_valor_comissao DECIMAL(10,2);

    SELECT id_vendedor, valor_total 
    INTO v_id_vendedor, v_valor_total
    FROM Vendas
    WHERE id_venda = p_id_venda;

    SET v_valor_comissao = (v_valor_total * p_percentual_comissao) / 100;

    INSERT INTO Comissoes_Vendedores 
        (id_vendedor, id_venda, valor_venda, valor_comissao, status_pagamento)
    VALUES 
        (v_id_vendedor, p_id_venda, v_valor_total, v_valor_comissao, 'Pendente');

END $$

DELIMITER ;