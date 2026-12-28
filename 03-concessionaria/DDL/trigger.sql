DELIMITER //
CREATE TRIGGER trigger_valida_veiculos
BEFORE INSERT ON veiculos
FOR EACH ROW
BEGIN
    DECLARE v_categoria VARCHAR(25);

    SELECT nome_categoria INTO v_categoria
    FROM tipo_veiculo
    INNER JOIN categoria
    ON tipo_veiculo.id_categoria = categoria.id_categoria
    WHERE tipo_veiculo.id_tipo_veiculo = NEW.id_tipo_veiculo;

    IF v_categoria = 'Terrestre' THEN 
        IF NEW.placa IS NULL
            OR NEW.quilometragem IS NULL OR NEW.quilometragem < 0
            OR (NEW.horas_uso IS NOT NULL AND NEW.horas_uso > 0) THEN
            
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Veículos terrestres exigem placa e quilometragem, e horas_uso deve ser nulo.';
        END IF;

    ELSEIF v_categoria IN ('Aéreo', 'Aquático') THEN 
        IF NEW.placa IS NOT NULL
            OR (NEW.quilometragem IS NOT NULL AND NEW.quilometragem > 0)
            OR NEW.horas_uso IS NULL OR NEW.horas_uso < 0 THEN

            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Veículos aéreos/aquáticos exigem horas_uso, e placa/quilometragem devem ser nulos.';
        END IF;

    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Categoria de veiculo inválida ou não reconhecida no sistema.';
    END IF;
END //
DELIMITER ;
