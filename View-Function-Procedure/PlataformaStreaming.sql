CREATE TABLE `administrador` (
  `id_admin` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha_hash` varchar(11) NOT NULL
);

CREATE TABLE `avaliacao` (
  `id_avaliacao` int(11) NOT NULL,
  `id_perfil` int(11) NOT NULL,
  `id_conteudo` int(11) NOT NULL,
  `nota` tinyint(4) NOT NULL,
  `data_avaliacao` date DEFAULT NULL,
  CHECK (`nota` BETWEEN 1 AND 5)
);

CREATE TABLE `conteudo` (
  `id_conteudo` int(11) NOT NULL,
  `id_admin` int(11) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `ano_lancamento` date NOT NULL,
  `duracao_segundos` time NOT NULL,
  `sinopse` varchar(255) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `ativo` varchar(50) NOT NULL
);

CREATE TABLE `conteudo_genero` (
  `id_conteudo` int(11) NOT NULL,
  `id_genero` int(11) NOT NULL
);

CREATE TABLE `episodio` (
  `id_conteudo` int(11) NOT NULL,
  `numero_temporada` int(11) NOT NULL,
  `numero_episodio` int(11) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `duracao_segundos` time NOT NULL
);

CREATE TABLE `genero` (
  `id_genero` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL
);

CREATE TABLE `historico_visualizacao` (
  `id_historico` int(11) NOT NULL,
  `id_perfil` int(11) NOT NULL,
  `id_conteudo` int(11) NOT NULL,
  `numero_temporada` int(11) DEFAULT NULL,
  `numero_episodio` int(11) DEFAULT NULL,
  `data_hora_inicio` datetime NOT NULL,
  `data_hora_fim` datetime DEFAULT NULL,
  `tempo_reproduzido_segundos` time NOT NULL,
  `posicao_segundos` time NOT NULL,
  `concluido` enum('s','n') NOT NULL,
  `dispositivo` varchar(25) NOT NULL
);

CREATE TABLE `perfil` (
  `id_perfil` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `nome` varchar(25) DEFAULT NULL,
  `data_criacao` date NOT NULL,
  `ativo` enum('ativo','desativo') DEFAULT 'desativo'
);

CREATE TABLE `recomendacao` (
  `id_recomendacao` int(11) NOT NULL,
  `id_perfil` int(11) NOT NULL,
  `id_conteudo` int(11) NOT NULL,
  `score_relevancia` decimal(5,4) DEFAULT NULL,
  `data_geracao` date DEFAULT NULL,
  `versao_modelo` text DEFAULT NULL,
  CHECK (`score_relevancia` BETWEEN 0 AND 1)
);

CREATE TABLE `temporada` (
  `id_conteudo` int(11) NOT NULL,
  `numero_temporada` int(11) NOT NULL
);

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `nome` varchar(25) NOT NULL,
  `email` varchar(50) NOT NULL,
  `senha_hash` varchar(50) NOT NULL,
  `data_cadastro` date NOT NULL,
  `ativo` enum('ativo','desativo') DEFAULT 'desativo'
);

ALTER TABLE `administrador`
  ADD PRIMARY KEY (`id_admin`),
  ADD UNIQUE KEY `email` (`email`);

ALTER TABLE `avaliacao`
  ADD PRIMARY KEY (`id_avaliacao`),
  ADD UNIQUE KEY `id_perfil` (`id_perfil`,`id_conteudo`),
  ADD KEY `id_conteudo` (`id_conteudo`);

ALTER TABLE `conteudo`
  ADD PRIMARY KEY (`id_conteudo`),
  ADD KEY `conteudo_ibfk_1` (`id_admin`);

ALTER TABLE `conteudo_genero`
  ADD PRIMARY KEY (`id_conteudo`,`id_genero`),
  ADD KEY `id_genero` (`id_genero`);

ALTER TABLE `episodio`
  ADD PRIMARY KEY (`id_conteudo`,`numero_temporada`,`numero_episodio`);

ALTER TABLE `genero`
  ADD PRIMARY KEY (`id_genero`),
  ADD UNIQUE KEY `nome` (`nome`);

ALTER TABLE `historico_visualizacao`
  ADD PRIMARY KEY (`id_historico`),
  ADD KEY `historico_visualizacao_ibfk_1` (`id_perfil`),
  ADD KEY `historico_visualizacao_ibfk_2` (`id_conteudo`),
  ADD KEY `historico_visualizacao_ibfk_3` (`id_conteudo`,`numero_temporada`,`numero_episodio`);

ALTER TABLE `perfil`
  ADD PRIMARY KEY (`id_perfil`),
  ADD KEY `perfil_ibfk_1` (`id_usuario`);

ALTER TABLE `recomendacao`
  ADD PRIMARY KEY (`id_recomendacao`),
  ADD UNIQUE KEY `id_perfil` (`id_perfil`,`id_conteudo`),
  ADD KEY `id_conteudo` (`id_conteudo`);

ALTER TABLE `temporada`
  ADD PRIMARY KEY (`id_conteudo`,`numero_temporada`);

ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`);

ALTER TABLE `administrador`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `avaliacao`
  MODIFY `id_avaliacao` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `conteudo`
  MODIFY `id_conteudo` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `genero`
  MODIFY `id_genero` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `historico_visualizacao`
  MODIFY `id_historico` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `perfil`
  MODIFY `id_perfil` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `recomendacao`
  MODIFY `id_recomendacao` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `avaliacao`
  ADD CONSTRAINT `avaliacao_ibfk_1` FOREIGN KEY (`id_perfil`) REFERENCES `perfil` (`id_perfil`),
  ADD CONSTRAINT `avaliacao_ibfk_2` FOREIGN KEY (`id_conteudo`) REFERENCES `conteudo` (`id_conteudo`);

ALTER TABLE `conteudo`
  ADD CONSTRAINT `conteudo_ibfk_1` FOREIGN KEY (`id_admin`) REFERENCES `administrador` (`id_admin`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `conteudo_genero`
  ADD CONSTRAINT `conteudo_genero_ibfk_1` FOREIGN KEY (`id_conteudo`) REFERENCES `conteudo` (`id_conteudo`) ON DELETE CASCADE,
  ADD CONSTRAINT `conteudo_genero_ibfk_2` FOREIGN KEY (`id_genero`) REFERENCES `genero` (`id_genero`) ON DELETE CASCADE;

ALTER TABLE `episodio`
  ADD CONSTRAINT `episodio_ibfk_1` FOREIGN KEY (`id_conteudo`,`numero_temporada`) REFERENCES `temporada` (`id_conteudo`,`numero_temporada`) ON DELETE CASCADE;

ALTER TABLE `historico_visualizacao`
  ADD CONSTRAINT `historico_visualizacao_ibfk_1` FOREIGN KEY (`id_perfil`) REFERENCES `perfil` (`id_perfil`) ON DELETE CASCADE,
  ADD CONSTRAINT `historico_visualizacao_ibfk_2` FOREIGN KEY (`id_conteudo`) REFERENCES `conteudo` (`id_conteudo`) ON DELETE CASCADE,
  ADD CONSTRAINT `historico_visualizacao_ibfk_3` FOREIGN KEY (`id_conteudo`,`numero_temporada`,`numero_episodio`) REFERENCES `episodio` (`id_conteudo`,`numero_temporada`,`numero_episodio`) ON DELETE CASCADE;

ALTER TABLE `perfil`
  ADD CONSTRAINT `perfil_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `recomendacao`
  ADD CONSTRAINT `recomendacao_ibfk_1` FOREIGN KEY (`id_perfil`) REFERENCES `perfil` (`id_perfil`),
  ADD CONSTRAINT `recomendacao_ibfk_2` FOREIGN KEY (`id_conteudo`) REFERENCES `conteudo` (`id_conteudo`);

ALTER TABLE `temporada`
  ADD CONSTRAINT `temporada_ibfk_1` FOREIGN KEY (`id_conteudo`) REFERENCES `conteudo` (`id_conteudo`) ON DELETE CASCADE;

INSERT INTO `administrador` (`id_admin`, `nome`, `email`, `senha_hash`) VALUES
(1, 'Lucas Almeida', 'lucas.admin@streamflix.com', '839201'),
(2, 'Mariana Costa', 'mariana.admin@streamflix.com', '471920'),
(3, 'Rafael Souza', 'rafael.admin@streamflix.com', '918273');

INSERT INTO `usuario` (`id_usuario`, `nome`, `email`, `senha_hash`, `data_cadastro`, `ativo`) VALUES
(1, 'Ana Beatriz', 'ana.beatriz@email.com', 'hash_ana_98a7f6e5d4c3b2a1', '2026-01-15', 'ativo'),
(2, 'Carlos Eduardo', 'cadu.lima@email.com', 'hash_cadu_12b3c4d5e6f7a8b9', '2026-02-03', 'ativo'),
(3, 'Fernanda Rocha', 'fer.rocha@email.com', 'hash_fer_54e3d2c1b0a9f8e7', '2026-02-20', 'ativo'),
(4, 'Gabriel Martins', 'g.martins@email.com', 'hash_gab_77aa88bb99cc00dd', '2026-03-10', 'desativo'),
(5, 'Juliana Alves', 'ju.alves@email.com', 'hash_jul_33ff22ee11dd00cc', '2026-04-05', 'ativo'),
(6, 'Thiago Pereira', 'thiago.p@email.com', 'hash_thi_66cc77bb88aa99ff', '2026-05-18', 'ativo');

INSERT INTO `perfil` (`id_perfil`, `id_usuario`, `nome`, `data_criacao`, `ativo`) VALUES
(1, 1, 'Ana', '2026-01-15', 'ativo'),
(2, 1, 'Kids', '2026-01-16', 'ativo'),
(3, 2, 'Cadu', '2026-02-03', 'ativo'),
(4, 2, 'Sala', '2026-02-04', 'desativo'),
(5, 3, 'Fernanda', '2026-02-20', 'ativo'),
(6, 4, 'Gabriel', '2026-03-10', 'desativo'),
(7, 5, 'Juliana', '2026-04-05', 'ativo'),
(8, 5, 'Casal', '2026-04-06', 'ativo'),
(9, 6, 'Thiago', '2026-05-18', 'ativo');

INSERT INTO `conteudo` (`id_conteudo`, `id_admin`, `titulo`, `ano_lancamento`, `duracao_segundos`, `sinopse`, `tipo`, `ativo`) VALUES
(1, 1, 'Horizonte de Eventos', '2024-07-12', '02:08:30', 'Uma nave espacial cruza os limites de um buraco negro em busca de respostas.', 'FILME', 'ativo'),
(2, 1, 'A Última Estação', '2023-11-03', '01:54:15', 'Dois antigos amores se reencontram inesperadamente em uma estação de trem.', 'FILME', 'ativo'),
(3, 2, 'Sombras de São Paulo', '2025-03-21', '00:45:40', 'Uma investigação noturna revela segredos sombrios pela metrópole.', 'SERIE', 'ativo'),
(4, 2, 'Código Fantasma', '2022-08-19', '01:42:10', 'Um hacker enfrenta uma rede secreta que manipula dados globais.', 'FILME', 'ativo'),
(5, 3, 'Crônicas do Sertão', '2025-06-10', '00:41:00', 'Histórias reais e emocionantes do cotidiano no interior nordestino.', 'SERIE', 'ativo'),
(6, 1, 'O Arquiteto do Tempo', '2026-01-22', '02:25:00', 'Um relojoeiro descobre como alterar pequenas escolhas do passado.', 'FILME', 'ativo'),
(7, 3, 'Noite em Copacabana', '2021-12-14', '01:49:20', 'Comédia dramática sobre personagens que cruzam caminhos na orla carioca.', 'FILME', 'desativo'),
(8, 2, 'Planeta Azul Profundo', '2024-04-22', '00:52:40', 'Mergulho inédito nas fossas oceânicas e na vida marinha extrema.', 'FILME', 'ativo');

INSERT INTO `genero` (`id_genero`, `nome`) VALUES
(1, 'Ficção Científica'),
(2, 'Drama'),
(3, 'Suspense'),
(4, 'Ação'),
(5, 'Documentário'),
(6, 'Comédia');

INSERT INTO `conteudo_genero` (`id_conteudo`, `id_genero`) VALUES
(1, 1),
(1, 2),
(2, 2),
(2, 3),
(3, 3),
(3, 4),
(4, 1),
(4, 4),
(5, 2),
(5, 6),
(6, 1),
(6, 3),
(7, 6),
(7, 2),
(8, 5);

INSERT INTO `temporada` (`id_conteudo`, `numero_temporada`) VALUES
(3, 1),
(3, 2),
(5, 1);

INSERT INTO `episodio` (`id_conteudo`, `numero_temporada`, `numero_episodio`, `titulo`, `duracao_segundos`) VALUES
(3, 1, 1, 'Piloto na Neblina', '00:45:40'),
(3, 1, 2, 'Rota de Fuga', '00:48:10'),
(3, 2, 1, 'Acerto de Contas', '00:50:10'),
(5, 1, 1, 'O Vaqueiro e o Vento', '00:41:00'),
(5, 1, 2, 'Águas do Rio', '00:42:00');

INSERT INTO `historico_visualizacao` (
  `id_historico`, `id_perfil`, `id_conteudo`, `numero_temporada`, `numero_episodio`,
  `data_hora_inicio`, `data_hora_fim`, `tempo_reproduzido_segundos`,
  `posicao_segundos`, `concluido`, `dispositivo`
) VALUES
(1, 1, 1, NULL, NULL, '2026-11-10 20:00:00', '2026-11-10 22:08:30', '02:08:30', '02:08:30', 's', 'Smart TV'),
(2, 1, 3, 1, 1, '2026-11-12 21:15:00', '2026-11-12 22:00:40', '00:45:40', '00:45:40', 's', 'Notebook'),
(3, 1, 3, 1, 2, '2026-11-13 21:30:00', NULL, '00:20:00', '00:20:00', 'n', 'Notebook'),
(4, 3, 5, 1, 1, '2026-11-14 19:10:00', '2026-11-14 19:51:00', '00:41:00', '00:41:00', 's', 'Celular'),
(5, 3, 5, 1, 1, '2026-11-15 18:00:00', '2026-11-15 18:15:00', '00:15:00', '00:41:00', 's', 'Tablet');

INSERT INTO `avaliacao` (`id_avaliacao`, `id_perfil`, `id_conteudo`, `nota`, `data_avaliacao`) VALUES
(1, 1, 1, 5, '2026-11-10'),
(2, 1, 3, 4, '2026-11-12'),
(3, 3, 5, 5, '2026-11-14'),
(4, 5, 6, 4, '2026-11-16'),
(5, 7, 2, 3, '2026-11-18');

INSERT INTO `recomendacao` (`id_recomendacao`, `id_perfil`, `id_conteudo`, `score_relevancia`, `data_geracao`, `versao_modelo`) VALUES
(1, 1, 4, 0.9420, '2026-11-19', 'v1.2-collaborative'),
(2, 1, 6, 0.8875, '2026-11-19', 'v1.2-collaborative'),
(3, 3, 1, 0.9100, '2026-11-19', 'v1.2-collaborative'),
(4, 5, 3, 0.8540, '2026-11-20', 'v1.3-hybrid'),
(5, 7, 8, 0.7930, '2026-11-20', 'v1.3-hybrid');

/*View Listar filmes e séries com seus gêneros
Explicação: Junta os títulos com os respectivos géneros através da tabela conteudo_genero
para facilitar a listagem do catálogo.*/
CREATE VIEW lista_filmes_series AS
SELECT c.titulo, c.sinopse, c.tipo, c.duracao_segundos, c.ano_lancamento, g.nome as genero
FROM conteudo c
inner join conteudo_genero cg
on c.id_conteudo = cg.id_conteudo
inner join genero g 
on cg.id_genero = g.id_genero;

SELECT * FROM lista_filmes_series;

/*View Histórico de visualizações dos perfis
Explicação: Mostra o histórico de sessões com o nome do perfil, o título do conteúdo,
o título do episódio (quando for série, mantendo filmes com LEFT JOIN), a data/hora
de início, o tempo reproduzido e se foi concluido.*/
CREATE VIEW vw_historico_visualizacao AS
SELECT
    p.nome AS perfil,
    c.titulo AS conteudo,
    e.titulo AS episodio,
    h.data_hora_inicio,
    h.tempo_reproduzido_segundos,
    h.concluido
FROM historico_visualizacao h
INNER JOIN perfil p ON h.id_perfil = p.id_perfil
INNER JOIN conteudo c ON h.id_conteudo = c.id_conteudo
LEFT JOIN episodio e ON h.id_conteudo = e.id_conteudo AND h.numero_temporada = e.numero_temporada AND h.numero_episodio = e.numero_episodio;

SELECT * FROM vw_historico_visualizacao;

/*View para visualizar a média das notas dos usuários
Explicação: Calcula a média geral de todas as notas registradas na tabela.*/
Create VIEW `media_avaliacoes` as 
Select AVG(`nota`) as `media_nota` from `avaliacao`;

Select * from media_avaliacoes;

/*Function Calcular o tempo total assistido por perfil*/
DELIMITER $$

CREATE FUNCTION calculo_tempo_gasto(id INT)
RETURNS TIME
BEGIN
    DECLARE total INT;

    SELECT SUM(tempo_reproduzido_segundos)
    INTO total
    FROM historico_visualizacao h
    WHERE h.id_perfil = id;

    RETURN SEC_TO_TIME(total);
END $$

DELIMITER ;

SELECT calculo_tempo_gasto(1);

/*Function Contar quantos episódios uma série possui*/
DELIMITER $$

CREATE FUNCTION contar_episodios_serie(p_id_conteudo INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_total INT;

    SELECT COUNT(*)
    INTO v_total
    FROM episodio
    WHERE id_conteudo = p_id_conteudo;

    RETURN v_total;
END$$

DELIMITER ;

SELECT
    c.titulo,
    contar_episodios_serie(c.id_conteudo) AS total_episodios
FROM conteudo c
WHERE c.tipo = 'SERIE';

/*Procedure para cadastrar um conteúdo*/
DELIMITER $$

CREATE PROCEDURE `p_cadastrar_conteudo` (
  IN `p_id_admin` INT(11),
  IN `p_titulo` VARCHAR(100),
  IN `p_ano_lancamento` DATE,
  IN `p_duracao_segundos` TIME,
  IN `p_sinopse` VARCHAR(255),
  IN `p_tipo` VARCHAR(50),
  IN `p_ativo` VARCHAR(50)
)
BEGIN
  INSERT INTO `conteudo` (
    `id_admin`,
    `titulo`,
    `ano_lancamento`,
    `duracao_segundos`,
    `sinopse`,
    `tipo`,
    `ativo`
  ) VALUES (
    `p_id_admin`,
    `p_titulo`,
    `p_ano_lancamento`,
    `p_duracao_segundos`,
    `p_sinopse`,
    `p_tipo`,
    `p_ativo`
  );
END$$

DELIMITER ;

CALL `p_cadastrar_conteudo`(
  1,
  'Interestelar',
  '2014-11-07',
  '02:49:00',
  'Exploradores viajam por um buraco de minhoca no espaço.',
  'FILME',
  'ativo'
);

SELECT * FROM `conteudo` WHERE `titulo`='Interestelar';

/*Procedure Registrar uma avaliação*/
DELIMITER $$

CREATE PROCEDURE sp_registrar_avaliacao(
    IN p_id_perfil   INT,
    IN p_id_conteudo INT,
    IN p_nota        INT
)
BEGIN
    DECLARE v_qtd INT DEFAULT 0;

    IF p_nota IS NULL OR p_nota < 1 OR p_nota > 5 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Nota invalida: informe um valor de 1 a 5.';
    END IF;

    SELECT COUNT(*) INTO v_qtd
      FROM perfil p
      JOIN usuario u ON u.id_usuario = p.id_usuario
     WHERE p.id_perfil = p_id_perfil
       AND p.ativo = 'ativo'
       AND u.ativo = 'ativo';
    IF v_qtd = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Perfil inexistente ou inativo (ou conta inativa).';
    END IF;

    SELECT COUNT(*) INTO v_qtd
      FROM conteudo
     WHERE id_conteudo = p_id_conteudo
       AND ativo = 'ativo';
    IF v_qtd = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Conteudo inexistente ou inativo.';
    END IF;

    INSERT INTO avaliacao (id_perfil, id_conteudo, nota, data_avaliacao)
    VALUES (p_id_perfil, p_id_conteudo, p_nota, CURDATE())
    ON DUPLICATE KEY UPDATE
        nota = p_nota,
        data_avaliacao = CURDATE();

    SELECT 'Avaliacao registrada com sucesso.' AS mensagem,
           p_id_perfil AS id_perfil,
           p_id_conteudo AS id_conteudo,
           p_nota AS nota;
END$$

DELIMITER ;

CALL sp_registrar_avaliacao(1, 1, 4);
CALL sp_registrar_avaliacao(1, 4, 5);

SELECT p.nome AS perfil, c.titulo, a.nota, a.data_avaliacao
  FROM avaliacao a
  JOIN perfil p   ON p.id_perfil   = a.id_perfil
  JOIN conteudo c ON c.id_conteudo = a.id_conteudo
 WHERE a.id_perfil = 1
 ORDER BY c.titulo;

/*Procedure Registrar uma sessão de reprodução*/
DELIMITER $$

CREATE PROCEDURE sp_registrar_sessao_reproducao(
    IN  p_id_perfil          INT,
    IN  p_id_conteudo        INT,
    IN  p_numero_temporada   INT,
    IN  p_numero_episodio    INT,
    IN  p_dispositivo        VARCHAR(25),
    IN  p_tempo_reproduzido  INT,   -- segundos consumidos na sessao
    IN  p_posicao            INT,   -- segundos: ponto para retomar
    OUT p_id_historico       INT
)
BEGIN
    DECLARE v_qtd       INT DEFAULT 0;
    DECLARE v_tipo      VARCHAR(50);
    DECLARE v_duracao   INT;
    DECLARE v_posicao   INT;
    DECLARE v_concluido CHAR(1);
    DECLARE v_fim       DATETIME;

    IF p_dispositivo IS NULL OR TRIM(p_dispositivo) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Informe o dispositivo utilizado.';
    END IF;
    IF p_tempo_reproduzido IS NULL OR p_tempo_reproduzido < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Tempo reproduzido invalido: deve ser maior ou igual a zero.';
    END IF;
    IF p_posicao IS NULL OR p_posicao < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Posicao invalida: deve ser maior ou igual a zero.';
    END IF;

    SELECT COUNT(*) INTO v_qtd
      FROM perfil p
      JOIN usuario u ON u.id_usuario = p.id_usuario
     WHERE p.id_perfil = p_id_perfil
       AND p.ativo = 'ativo'
       AND u.ativo = 'ativo';
    IF v_qtd = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Perfil inexistente ou inativo (ou conta inativa).';
    END IF;

    SELECT UPPER(TRIM(tipo)), TIME_TO_SEC(duracao_segundos)
      INTO v_tipo, v_duracao
      FROM conteudo
     WHERE id_conteudo = p_id_conteudo
       AND ativo = 'ativo';
    IF v_tipo IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Conteudo inexistente ou inativo.';
    END IF;

    IF v_tipo = 'FILME' THEN
        IF p_numero_temporada IS NOT NULL OR p_numero_episodio IS NOT NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Filme nao possui temporada nem episodio: deixe esses campos NULL.';
        END IF;
    ELSE
        IF p_numero_temporada IS NULL OR p_numero_episodio IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Serie exige numero da temporada e do episodio.';
        END IF;

        SET v_duracao = NULL;
        SELECT TIME_TO_SEC(duracao_segundos) INTO v_duracao
          FROM episodio
         WHERE id_conteudo      = p_id_conteudo
           AND numero_temporada = p_numero_temporada
           AND numero_episodio  = p_numero_episodio;
        IF v_duracao IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Episodio inexistente nesta serie.';
        END IF;
    END IF;

    SET v_posicao   = LEAST(p_posicao, v_duracao);
    SET v_concluido = IF(v_posicao >= v_duracao, 's', 'n');
    SET v_fim       = NOW();

    INSERT INTO historico_visualizacao (
        id_perfil, id_conteudo, numero_temporada, numero_episodio,
        data_hora_inicio, data_hora_fim,
        tempo_reproduzido_segundos, posicao_segundos, concluido, dispositivo
    )
    VALUES (
        p_id_perfil, p_id_conteudo, p_numero_temporada, p_numero_episodio,
        v_fim - INTERVAL p_tempo_reproduzido SECOND, v_fim,
        SEC_TO_TIME(p_tempo_reproduzido), SEC_TO_TIME(v_posicao),
        v_concluido, TRIM(p_dispositivo)
    );

    SET p_id_historico = LAST_INSERT_ID();
END$$

DELIMITER ;

CALL sp_registrar_avaliacao(1, 1, 4);
CALL sp_registrar_avaliacao(1, 4, 5);

SELECT p.nome AS perfil, c.titulo, a.nota, a.data_avaliacao
  FROM avaliacao a
  JOIN perfil p   ON p.id_perfil   = a.id_perfil
  JOIN conteudo c ON c.id_conteudo = a.id_conteudo
 WHERE a.id_perfil = 1
 ORDER BY c.titulo;

CALL sp_registrar_sessao_reproducao(1, 2, NULL, NULL, 'Celular', 3000, 3000, @id_hist);
SELECT @id_hist AS id_historico_criado;

CALL sp_registrar_sessao_reproducao(1, 3, 1, 2, 'Smart TV', 1500, 9999, @id_hist);
SELECT @id_hist AS id_historico_criado;

SELECT h.id_historico, p.nome AS perfil, c.titulo,
       h.numero_temporada AS temp, h.numero_episodio AS ep,
       h.tempo_reproduzido_segundos AS tempo, h.posicao_segundos AS posicao,
       h.concluido, h.dispositivo
  FROM historico_visualizacao h
  JOIN perfil p   ON p.id_perfil   = h.id_perfil
  JOIN conteudo c ON c.id_conteudo = h.id_conteudo
 WHERE h.id_perfil = 1
 ORDER BY h.id_historico;
