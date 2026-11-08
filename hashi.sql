-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 08/11/2026 às 03:02
-- Versão do servidor: 10.11.16-MariaDB
-- Versão do PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `hashi`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes`
--

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL,
  `id_endereco_cliente` int(11) DEFAULT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `telefone` char(15) DEFAULT NULL,
  `tipo_entrega` enum('entrega','retirda') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `id_endereco_cliente`, `nome`, `telefone`, `tipo_entrega`) VALUES
(13, NULL, 'Rodrigo', '19 992343495', NULL),
(14, NULL, 'Rodrigo', '123456789', NULL),
(15, NULL, 'Rodrigo', '19 992343496', NULL),
(16, NULL, 'Rodrigo', '19 992343498', NULL),
(17, NULL, 'Rodrigo', '19 992343499', NULL),
(18, NULL, 'Rodrigo', '19 992343491', NULL),
(19, NULL, 'Rodrigo', '19 992343492', NULL),
(20, NULL, 'Rodrigo', '123456', NULL),
(21, NULL, '1', '1', NULL),
(22, NULL, 'teste', 'teste', NULL),
(23, NULL, '', '', NULL),
(24, NULL, 'Ana Luiza Souza Silva', '19995543913', NULL),
(25, NULL, 'gabi', ']', NULL),
(26, NULL, '~~', '´~', NULL),
(27, NULL, 'juninho', '3', NULL),
(28, NULL, 'balcao', 'balcao', NULL),
(29, NULL, 'balcao', 'ba', NULL),
(30, NULL, 'ana', '19992638023', NULL),
(31, NULL, '.', '.', NULL),
(32, NULL, 'elen', '19992694552', NULL),
(33, NULL, '-', '1999291164', NULL),
(34, NULL, 'leda', '19991252124', NULL),
(35, NULL, 'soraia', '19992720474', NULL),
(36, NULL, 'ana', '19991066156', NULL),
(37, NULL, 'neta', '19995103239', NULL),
(38, NULL, 'lucimar', '19996876555', NULL),
(39, NULL, 'rita', '19991679225', NULL),
(40, NULL, 'Sueli Paulo Setubal', '19993693580', NULL),
(41, NULL, 'Higor Augusto', '19991388035', NULL),
(42, NULL, 'Andrea', '19994313515', NULL),
(43, NULL, 'Clara Prado', '19991587136', NULL),
(44, NULL, 'Jessica', '19991100403', NULL),
(45, NULL, 'Melena Albano', '19992694968', NULL),
(46, NULL, '.', '19992911464', NULL),
(47, NULL, 'Thiego 19', '19993357218', NULL),
(48, NULL, 'Adriano Leite', '16997006470', NULL),
(49, NULL, 'Catita', '19982923240', NULL),
(50, NULL, 'Lia Clinte Correia', '16988290630', NULL),
(51, NULL, 'Robson', '19991877454', NULL),
(52, NULL, 'Douglas', '19992819891', NULL),
(53, NULL, 'Raquel', '19997243046', NULL),
(54, NULL, 'Hello', '19984205603', NULL),
(55, NULL, 'Fabiana Veronez', '19992991700', NULL),
(56, NULL, 'Eduardo', '19991808312', NULL),
(57, NULL, 'Aline Bianche', '19997071152', NULL),
(58, NULL, 'Lorena/ Paty Perissinoto', '19994007835', NULL),
(59, NULL, 'Natalia Suano', '19993054155', NULL),
(60, NULL, 'Ifood - Kafia Abrao', '5948', NULL),
(61, NULL, 'Mesa 1', 'Mesa 1', NULL),
(62, NULL, 'Marina', '19993664139', NULL),
(63, NULL, 'Ifood - Franciely Fernanda', '8356', NULL),
(64, NULL, 'Mesa 2', 'Mesa 2', NULL),
(65, NULL, 'Ifood - Roberta da Cruz Francisco', '3917', NULL),
(66, NULL, 'Eduardo Ana Amelia', '19992603999', NULL),
(67, NULL, 'Maycon Felipe', '19984369343', NULL),
(68, NULL, 'Ifood - Giovana Brunchport', '6009', NULL),
(69, NULL, 'Patricia', '19993464227', NULL),
(70, NULL, 'Silvia', '19989481691', NULL),
(71, NULL, 'Luzia Silva', '19999284571', NULL),
(72, NULL, 'Maria Pelvine', '19995305453', NULL),
(73, NULL, 'Paula Cras Lopes', '19993787242', NULL),
(74, NULL, 'Leandro', '19989684968', NULL),
(75, NULL, 'Didô', '19981149694', NULL),
(76, NULL, 'Ifood - Giovanna Santos', '3606', NULL),
(77, NULL, 'Thais', '19994937679', NULL),
(78, NULL, 'Ifood - Leticia Lippi', '7547', NULL),
(79, NULL, 'nany', '19991453135', NULL),
(80, NULL, 'cuca', '19999808585', NULL),
(81, NULL, 'gabriel', '19994848561', NULL),
(82, NULL, '19986110353', 'mariao', NULL),
(83, NULL, 'sergio', '19971095062', NULL),
(84, NULL, 'andressa', '19986092382', NULL),
(85, NULL, 'fran', '19994996903', NULL),
(86, NULL, 'silvana', '11973784858', NULL),
(87, NULL, 'isa', '19989264357', NULL),
(88, NULL, 'sofia', '19992134824', NULL),
(89, NULL, '19994689917', 'gabi', NULL),
(90, NULL, 'maria', '19994352345', NULL),
(91, NULL, 'juninho', '19992014763', NULL),
(92, NULL, 'vitoria', '19997217338', NULL),
(93, NULL, 'vanessa', '11989064597', NULL),
(94, NULL, 'mb', '19994212673', NULL),
(95, NULL, 'bruno', '19994254739', NULL),
(96, NULL, 'fabi', '19991152070', NULL),
(97, NULL, 'jenyfer', '19994305948', NULL),
(98, NULL, 'maria', '19995889266', NULL),
(99, NULL, 'anderson', '19994067088', NULL),
(100, NULL, 'mary', '19992528357', NULL),
(101, NULL, 'lilian', '19984541720', NULL),
(102, NULL, 'giovana', '19989983280', NULL),
(103, NULL, 'kelen', '19989887204', NULL),
(104, NULL, 'leticia', '19991861381', NULL),
(105, NULL, 'marcia', '19991677378', NULL),
(106, NULL, 'Sonia Haitman', '19992434288', NULL),
(107, NULL, 'Debora', '19992161108', NULL),
(108, NULL, 'Robson C de Oliveira', '19991641234', NULL),
(109, NULL, 'Manú', '19994844547', NULL),
(110, NULL, 'Bruna Caixeta', '3592019190', NULL),
(111, NULL, 'Carlos Eduardo da Silva', '19998950398', NULL),
(112, NULL, 'Aneile', '19993097470', NULL),
(113, NULL, 'Thais', '19997178444', NULL),
(114, NULL, 'Ifood - Maycon Nagai', '7478', NULL),
(115, NULL, 'Laura Livia', '19992800507', NULL),
(116, NULL, 'Gustavo', '19994802476', NULL),
(117, NULL, 'Homero', '19993076886', NULL),
(118, NULL, 'Claudio', '19999983559', NULL),
(119, NULL, 'Matheus Ferbani Prado', '19991184940', NULL),
(120, NULL, 'Flavia Mazziero', '19995699000', NULL),
(121, NULL, 'Mariane Silva', '19993195566', NULL),
(122, NULL, 'Jesus Está Voltando (Marcelo)', '19996514503', NULL),
(123, NULL, 'Ivone', '19989074815', NULL),
(124, NULL, 'Ifood - Glaucia Garatini', '4615', NULL),
(125, NULL, 'Mariana Nori Maki UP Hair', '19993881635', NULL),
(126, NULL, 'Rosana Dias', '19991463320', NULL),
(127, NULL, 'Sandra Souza', '19993648140', NULL),
(128, NULL, 'Jéssica Danielle', '19978088330', NULL),
(129, NULL, 'Gabriela', '19995938910', NULL),
(130, NULL, 'Lourdes Helena Corrêa', '19993586591', NULL),
(131, NULL, 'Paula', '19995351506', NULL),
(132, NULL, 'Júlia', '19991049373', NULL),
(133, NULL, 'Ifood - Marcos Rigobello', '8008', NULL),
(134, NULL, 'Ruth Helena', '19992861368', NULL),
(135, NULL, 'Telvina', '19989768643', NULL),
(136, NULL, 'Mesa 3', 'Mesa 3', NULL),
(137, NULL, 'Paulo Scarpel', '19999753186', NULL),
(138, NULL, 'Nana Pazin', '19992706598', NULL),
(139, NULL, 'Karina Trovo', '11968635454', NULL),
(140, NULL, 'Ifood - Giovana Bruchport', '7982', NULL),
(141, NULL, 'Raissa', '19971281188', NULL),
(142, NULL, 'Ifood - Thiago Massaro', '2843', NULL),
(143, NULL, 'Adrian Sueli', '19982713166', NULL),
(144, NULL, 'Adriano Scovino', '19993790010', NULL),
(145, NULL, 'Flavia martins', '19998087057', NULL),
(146, NULL, 'Val', '19989890275', NULL),
(147, NULL, 'Cleide Sueli', '19998713080', NULL),
(148, NULL, 'Rosana', '19992622033', NULL),
(149, NULL, 'Erica Nacimento', '19991082368', NULL),
(150, NULL, 'Mateus Souza', '19991222721', NULL),
(151, NULL, 'Ifood - Carmen Lopes', '3594', NULL),
(152, NULL, 'Ronald', '11983537473', NULL),
(153, NULL, 'Felipe', '19992719215', NULL),
(154, NULL, 'Aline Domingues', '19995555909', NULL),
(155, NULL, 'Lúcelia', '19999431172', NULL),
(156, NULL, 'Ifood - Jack', '4664', NULL),
(157, NULL, 'Aline', '19992291514', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `enderecos_cliente`
--

CREATE TABLE `enderecos_cliente` (
  `id_endereco_cliente` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `rua` varchar(255) DEFAULT NULL,
  `numero` int(11) DEFAULT NULL,
  `bairro` varchar(255) DEFAULT NULL,
  `obs_endereco` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `enderecos_cliente`
--

INSERT INTO `enderecos_cliente` (`id_endereco_cliente`, `id_cliente`, `rua`, `numero`, `bairro`, `obs_endereco`) VALUES
(20, 17, '1', 1, 'Cohab II', NULL),
(21, 17, '1', 11, 'Cohab II', NULL),
(22, 22, '', 0, '', NULL),
(23, 22, 'teste', 1, 'Alto do Vale II', NULL),
(24, 24, 'Rua Dom Tomaz Vaqueiro', 948, 'Centro', NULL),
(25, 25, 'av transamozonica', 1235, 'Gatolândia', NULL),
(26, 26, 'agilberto figueiredo dos santos', 215, 'São Domingos', NULL),
(27, 27, 'antonio souza', 81, 'Aparecida', NULL),
(28, 30, 'helio franzone', 101, 'São Domingos', NULL),
(29, 32, 'belchior de souza', 307, 'Nenê Pereira Lima', NULL),
(30, 33, 'pedro boaratti', 175, 'Cohab II', NULL),
(31, 34, 'orlando espanha', 203, 'Maziero', NULL),
(32, 35, 'angelim carrara', 170, 'José Justi', NULL),
(33, 36, 'belo horizonte', 86, 'Vila Quintino', NULL),
(34, 37, 'domiciano custodio dias', 356, 'Vila Carvalho', NULL),
(35, 38, 'gabriel pinheiro', 713, 'Centro', NULL),
(36, 39, 'jd lavinia', 258, 'Vila Quintino', NULL),
(37, 40, 'Rua Agilberto Figueredo dos Santos', 215, 'São Domingos', NULL),
(38, 41, 'Rua Catharina Pisani Bedin', 101, 'Gildo Geraldo', NULL),
(39, 42, 'Rua Ary monteiro Dias', 211, 'Samanbaia', NULL),
(40, 43, 'Rua Primo Favero', 57, 'São Luiz', NULL),
(41, 44, 'Rua Sebastião Alves dos Santos', 57, 'Vila Carvalho', NULL),
(42, 46, 'Rua Pedro Boratt', 175, 'Cohab II', NULL),
(43, 48, 'Rua Galileu de Luna', 335, 'Alvorada', NULL),
(44, 50, 'Rua Saldanha Marinho', 686, 'Centro', NULL),
(45, 51, 'Rua Professor José Germano Silva', 172, 'Mocoquinha', NULL),
(46, 52, 'Rua Aristoteles A F Costa', 64, 'Anita Venturi Pricoli', NULL),
(47, 53, 'Av. José Alves Pinto', 333, 'São Luiz', NULL),
(48, 54, 'Rua Dr. Alcindo de Figueredo', 339, 'São Domingos', NULL),
(49, 55, 'Rua Venezuela', 87, 'Lavínia', NULL),
(50, 56, 'Rua Major Albertin Nogueira', 288, 'São Domingos', NULL),
(51, 57, 'Rua Cajuru', 142, 'Santa Maria', NULL),
(52, 59, 'Rua Paulo Abelardi', 896, 'Botânico', NULL),
(53, 60, 'Rua Antonio Rabelo Cisterma', 73, 'São Domingos', NULL),
(54, 62, 'Rua Pará', 435, 'Vila Santa Rosa', NULL),
(55, 63, 'Av. São Paulo', 205, 'Vila Lambari', NULL),
(56, 65, 'Rua Crispim Bastos Sobrinho', 407, 'Gilberto Rossetti', NULL),
(57, 66, 'Rua Curitiba', 75, 'Vila Quintino', NULL),
(58, 67, 'Rua Hélio Franzzoni', 342, 'São Domingos', NULL),
(59, 68, 'Rua Paschoal Raniere Mazili', 749, 'Centro', NULL),
(60, 69, 'Rua Domingos Giglio', 78, 'Brás', NULL),
(61, 70, 'Rua Maranhão', 119, 'Vila Santa Rosa', NULL),
(62, 71, 'Rua Miguel Nalfel', 120, 'Vila Naufel', NULL),
(63, 73, 'Rua Ângelo Abeline', 206, 'Vale Verde', NULL),
(64, 74, 'Rua Pedro Costal Pecin', 492, 'Nelson Niero', NULL),
(65, 75, 'Rua Pedro Picoli', 301, 'Chico Piscina', NULL),
(66, 76, 'Rua Fortunato Negri', 399, 'Alvorada', NULL),
(67, 77, 'Rua Otávio Erasmo Santiago', 212, 'Nenê Pereira Lima', NULL),
(68, 78, 'Rua Maria Zelia Palma Maziero', 130, 'Chico Piscina', NULL),
(69, 79, 'joao batista de carvalho', 50, 'Alvorada', NULL),
(70, 80, 'guatemala', 428, 'Chico Piscina', NULL),
(71, 81, 'luis antonio fernandes dia', 281, 'São Luiz', NULL),
(72, 82, 'paschoal ranieri mazili', 782, 'Santa Cecília', NULL),
(73, 83, 'professor jose barreto coelho', 298, 'Vila Quintino', NULL),
(74, 84, 'carlos alberto orestes', 157, 'Miguel Gomes', NULL),
(75, 85, 'heroino machado', 65, 'Vila Carvalho', NULL),
(76, 86, 'wenceslau bras', 216, 'Mocoquinha', NULL),
(77, 87, 'capitao francisco muniz barreto', 20, 'Chico Piscina', NULL),
(78, 88, 'eder ferreira da costa', 80, 'Lago dos Ipês', NULL),
(79, 89, 'avenida transamazonica', 1235, 'Gatolândia', NULL),
(80, 90, 'geraldo carlos santiago', 275, 'São Domingos', NULL),
(81, 91, 'antonio souza lima', 81, 'Aparecida', NULL),
(82, 92, 'domingos giglio', 59, 'Brás', NULL),
(83, 93, 'menotti pratali', 25, 'Nelson Niero', NULL),
(84, 94, 'claudio de souza xavier', 52, 'Botânico', NULL),
(85, 95, 'venilia quilice lopes', 204, 'Carlito Quilici', NULL),
(86, 94, 'claudio de souza xavier', 52, 'José André de Lima', NULL),
(87, 58, 'nicola menechino', 51, 'São José', NULL),
(88, 96, 'belmiro vincinaca', 133, 'Anita Venturi Pricoli', NULL),
(89, 97, 'abrahao venturi', 420, 'Cohab II', NULL),
(90, 98, 'paulo abelardi', 593, 'Botânico', NULL),
(91, 99, 'lauro grespan', 86, 'Anita Venturi Pricoli', NULL),
(92, 100, 'sebastiana queranza daniel', 168, 'Mocoquinha', NULL),
(93, 101, 'manoel martins pierre', 85, 'Chico Piscina', NULL),
(94, 102, 'padre manoel joaquim das dores', 344, 'Vila Santa Cruz', NULL),
(95, 104, 'jose alves furquim', 116, 'Alto do Vale II', NULL),
(96, 105, 'antonio cristovan', 356, 'Vila Mariana', NULL),
(97, 106, 'Rua Cuiabá', 89, 'Vila Quintino', NULL),
(98, 108, 'Rua Rio Grande do Sul', 167, 'Nova Mococa', NULL),
(99, 109, 'Rua Coronel José Pereira', 14, 'Descanso', NULL),
(100, 110, 'Rua Natal Batistela', 152, 'Cohab II', NULL),
(101, 112, 'Rua Manuel Gabriel', 168, 'Cohab II', NULL),
(102, 113, 'Praça Dr. Jeferson Ferraz', 90, 'Centro', NULL),
(103, 114, 'Rua Visconde do Rio Branco', 1305, 'Centro', NULL),
(104, 115, 'Rua Campos Salles', 67, 'Descanso', NULL),
(105, 117, 'Rua João Sulcadolnik', 91, 'Rigobelo', NULL),
(106, 119, 'Rua Roque Pezzo', 327, 'Mocoquinha', NULL),
(107, 121, 'Rua Pedro Costal Pecin', 225, 'São Francisco', NULL),
(108, 123, 'Rua João batista Brisiguelo Neto', 117, 'Nelson Niero', NULL),
(109, 126, 'Rua Costa Pereira', 299, 'Centro', NULL),
(110, 127, 'Rua Piauí', 501, 'Vila Santa Rosa', NULL),
(111, 128, 'Rua Alvim Leite', 62, 'José Justi', NULL),
(112, 129, 'Rua Mirtes Aparecida Favero Tanques', 193, 'Lago dos Ipês', NULL),
(113, 130, 'Rua Capitão José Joaquim', 351, 'Mocoquinha', NULL),
(114, 131, 'Rua Ângelo Abeline', 96, 'Vale Verde', NULL),
(115, 132, 'Av. Jacintho Pisani', 1445, 'Nenê Pereira Lima', NULL),
(116, 133, 'Rua Gentil Ferreira Silva', 494, 'São Domingos', NULL),
(117, 137, 'Praça Peincesa Isabel', 55, 'Rigobelo', NULL),
(118, 138, 'Av. Cristóvão Lima Guedes', 129, 'Vila Lambari', NULL),
(119, 139, 'Rua Dr. João Bravo Caldeira', 307, 'Chico Piscina', NULL),
(120, 140, 'Rua Paschoal Raniere Mazili', 749, 'Centro', NULL),
(121, 141, 'Rua Aulerino Duarte', 39, 'Vila Carvalho', NULL),
(122, 142, 'Rua Manoel Esmerino Ribeiro Lima', 57, 'São Luiz', NULL),
(123, 143, 'Rua Carlos Alberto Orestes', 158, 'Miguel Gomes', NULL),
(124, 145, 'Rua Maximiliano Andreoli', 106, 'Chico Piscina', NULL),
(125, 146, 'Rua Heroino Machado', 55, 'Vila Carvalho', NULL),
(126, 147, 'Rua tenente José Ferraz', 36, 'Santa Cecília', NULL),
(127, 148, 'Rua Rio Grande do Sul', 27, 'Vila Santa Rosa', NULL),
(128, 149, 'Rua Luis Armando Peres', 242, 'Botânico', NULL),
(129, 150, 'Rua Plínio Silva', 120, 'Cohab II', NULL),
(130, 151, 'Rua Anisio Viana Ferraz', 243, 'São Domingos', NULL),
(131, 152, 'Rua Guatemala', 46, 'Chico Piscina', NULL),
(132, 153, 'Rua Salvador Molo', 135, 'Chico Piscina', NULL),
(133, 154, 'Rua José de Alencar', 14, 'Cecap I', NULL),
(134, 155, 'Rua Antônia Uga Vital', 246, 'Vale Verde', NULL),
(135, 156, 'Rua Manoel Rodamanto Figueredo Ferraz', 301, 'São Domingos', NULL),
(136, 157, 'Rua Antônio Marchesini', 390, 'Cohab II', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `enderecos_fornecedor`
--

CREATE TABLE `enderecos_fornecedor` (
  `id_endereco_fornecedor` int(11) NOT NULL,
  `rua` varchar(255) DEFAULT NULL,
  `numero` int(11) DEFAULT NULL,
  `bairro` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `fornecedores`
--

CREATE TABLE `fornecedores` (
  `id_fornecedor` int(11) NOT NULL,
  `id_endereco_fornecedor` int(11) DEFAULT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `cidade` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_venda`
--

CREATE TABLE `itens_venda` (
  `id_item` int(11) NOT NULL,
  `id_venda` int(11) DEFAULT NULL,
  `id_produto` int(11) DEFAULT NULL,
  `valor_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `quantidade` int(11) NOT NULL DEFAULT 1,
  `obs_produto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `itens_venda`
--

INSERT INTO `itens_venda` (`id_item`, `id_venda`, `id_produto`, `valor_unitario`, `subtotal`, `quantidade`, `obs_produto`) VALUES
(40, 115, 81, 80.00, 80.00, 1, ''),
(41, 116, 46, 38.00, 38.00, 1, ''),
(42, 117, 85, 65.00, 130.00, 2, ''),
(43, 117, 29, 45.00, 45.00, 1, ''),
(44, 118, 79, 55.00, 55.00, 1, ''),
(45, 118, 38, 14.00, 14.00, 1, ''),
(46, 119, 22, 35.00, 105.00, 3, ''),
(47, 120, 85, 65.00, 65.00, 1, ''),
(48, 120, 36, 35.00, 35.00, 1, ''),
(49, 121, 79, 55.00, 55.00, 1, ''),
(50, 121, 95, 10.00, 10.00, 1, ''),
(51, 122, NULL, 10.00, 20.00, 2, ''),
(52, 123, 85, 65.00, 65.00, 1, ''),
(53, 124, 79, 55.00, 110.00, 2, ''),
(54, 125, 85, 65.00, 65.00, 1, ''),
(55, 125, 95, 10.00, 10.00, 1, ''),
(56, 126, 89, 110.00, 110.00, 1, ''),
(57, 127, 81, 80.00, 80.00, 1, ''),
(58, 127, NULL, 10.00, 10.00, 1, ''),
(59, 127, 95, 10.00, 10.00, 1, ''),
(60, 127, 118, 6.00, 6.00, 1, ''),
(61, 128, 89, 110.00, 110.00, 1, ''),
(62, 129, 46, 38.00, 152.00, 4, ''),
(63, 130, 52, 32.00, 64.00, 2, ''),
(64, 130, 61, 20.00, 20.00, 1, ''),
(65, 131, 85, 65.00, 65.00, 1, ''),
(66, 132, NULL, 130.00, 130.00, 1, ''),
(67, 132, 110, 15.00, 15.00, 1, ''),
(68, 133, 142, 10.00, 30.00, 3, ''),
(69, 133, 141, 10.00, 30.00, 3, ''),
(70, 134, 79, 55.00, 55.00, 1, ''),
(71, 135, 85, 65.00, 65.00, 1, ''),
(72, 136, 45, 38.00, 38.00, 1, ''),
(73, 136, 106, 6.00, 6.00, 1, ''),
(74, 137, 82, 105.00, 105.00, 1, ''),
(75, 137, 109, 15.00, 15.00, 1, ''),
(76, 138, 88, 40.00, 40.00, 1, ''),
(77, 139, 49, 38.00, 38.00, 1, ''),
(78, 140, 52, 32.00, 32.00, 1, ''),
(79, 141, 46, 38.00, 38.00, 1, ''),
(80, 141, 142, 10.00, 20.00, 2, ''),
(81, 142, 22, 35.00, 35.00, 1, ''),
(82, 143, NULL, 25.00, 50.00, 2, ''),
(83, 143, 77, 23.00, 23.00, 1, ''),
(84, 144, 81, 80.00, 80.00, 1, ''),
(85, 144, 107, 8.00, 8.00, 1, ''),
(86, 145, 89, 110.00, 110.00, 1, ''),
(88, 147, 143, 30.00, 30.00, 1, ''),
(89, 148, 81, 80.00, 80.00, 1, ''),
(90, 148, 95, 10.00, 10.00, 1, ''),
(91, 148, 107, 8.00, 8.00, 1, ''),
(92, 149, 123, 6.00, 24.00, 4, ''),
(93, 150, 85, 65.00, 65.00, 1, ''),
(96, 153, 80, 65.00, 65.00, 1, ''),
(100, 155, 82, 105.00, 105.00, 1, ''),
(101, 155, 95, 10.00, 10.00, 1, ''),
(102, 155, 61, 20.00, 20.00, 1, ''),
(103, 156, 123, 6.00, 12.00, 2, ''),
(104, 156, 126, 3.00, 3.00, 1, ''),
(107, 159, 85, 65.00, 65.00, 1, ''),
(108, 160, 124, 6.00, 12.00, 2, ''),
(109, 161, 122, 6.00, 24.00, 4, ''),
(110, 162, 57, 35.00, 35.00, 1, ''),
(111, 163, 79, 55.00, 55.00, 1, ''),
(112, 164, 79, 55.00, 55.00, 1, ''),
(113, 165, 122, 6.00, 6.00, 1, ''),
(114, 166, 28, 33.00, 33.00, 1, ''),
(115, 167, 79, 55.00, 55.00, 1, ''),
(116, 168, 85, 65.00, 65.00, 1, ''),
(117, 169, 121, 6.00, 12.00, 2, ''),
(118, 170, 85, 65.00, 65.00, 1, ''),
(121, 172, 61, 20.00, 40.00, 2, ''),
(122, 172, 105, 6.00, 12.00, 2, ''),
(124, 174, 34, 40.00, 40.00, 1, ''),
(125, 174, 79, 55.00, 55.00, 1, ''),
(126, 175, 89, 110.00, 110.00, 1, ''),
(127, 176, 80, 65.00, 65.00, 1, ''),
(128, 177, 46, 38.00, 76.00, 2, ''),
(129, 178, NULL, 10.00, 10.00, 1, ''),
(130, 178, 63, 50.00, 50.00, 1, ''),
(131, 179, 95, 10.00, 10.00, 1, ''),
(132, 179, 80, 65.00, 65.00, 1, ''),
(133, 180, 85, 65.00, 65.00, 1, ''),
(134, 181, 85, 65.00, 65.00, 1, ''),
(135, 182, 23, 35.00, 35.00, 1, ''),
(136, 183, 52, 32.00, 32.00, 1, ''),
(137, 184, 63, 50.00, 50.00, 1, ''),
(138, 185, 114, 6.00, 6.00, 1, ''),
(139, 185, 120, 7.00, 7.00, 1, ''),
(140, 186, 80, 65.00, 65.00, 1, ''),
(141, 187, 46, 38.00, 38.00, 1, ''),
(142, 188, 123, 6.00, 6.00, 1, ''),
(143, 189, 123, 6.00, 6.00, 1, ''),
(144, 190, 90, 150.00, 150.00, 1, ''),
(145, 190, 92, 5.00, 5.00, 1, ''),
(146, 190, 110, 15.00, 15.00, 1, ''),
(147, 191, 37, 18.00, 18.00, 1, ''),
(148, 191, 142, 10.00, 100.00, 10, ''),
(149, 191, 61, 20.00, 20.00, 1, ''),
(150, 192, NULL, 25.00, 25.00, 1, ''),
(151, 193, 89, 110.00, 110.00, 1, ''),
(153, 195, 89, 110.00, 110.00, 1, ''),
(154, 196, NULL, 130.00, 130.00, 1, ''),
(155, 197, 80, 65.00, 65.00, 1, ''),
(156, 198, 58, 5.00, 5.00, 1, ''),
(157, 198, 89, 110.00, 110.00, 1, ''),
(158, 199, NULL, 130.00, 130.00, 1, ''),
(159, 199, 57, 35.00, 35.00, 1, ''),
(160, 200, 85, 65.00, 65.00, 1, ''),
(161, 201, 80, 65.00, 65.00, 1, ''),
(162, 202, 61, 20.00, 20.00, 1, ''),
(163, 203, 142, 10.00, 20.00, 2, ''),
(164, 204, 85, 65.00, 65.00, 1, ''),
(165, 205, NULL, 10.00, 20.00, 2, ''),
(166, 206, 85, 65.00, 65.00, 1, ''),
(168, 208, 85, 65.00, 65.00, 1, ''),
(169, 209, NULL, 25.00, 25.00, 1, ''),
(170, 209, 111, 6.00, 6.00, 1, ''),
(171, 211, 91, 35.00, 35.00, 1, 'Rodana com apenas ceviche de salmão'),
(172, 211, NULL, 10.00, 10.00, 1, 'Meia porção de hot roll'),
(173, 212, 57, 35.00, 70.00, 2, 'mandar molho tarê a mais'),
(174, 213, NULL, 25.00, 25.00, 1, ''),
(175, 213, 61, 20.00, 20.00, 1, ''),
(176, 213, 107, 8.00, 8.00, 1, ''),
(177, 214, 81, 80.00, 80.00, 1, ''),
(178, 214, 92, 5.00, 5.00, 1, ''),
(179, 215, 39, 14.00, 14.00, 1, ''),
(180, 216, 63, 50.00, 50.00, 1, ''),
(181, 216, 37, 18.00, 18.00, 1, ''),
(182, 216, NULL, 25.00, 25.00, 1, ''),
(183, 217, 142, 10.00, 40.00, 4, ''),
(184, 217, 107, 8.00, 8.00, 1, ''),
(185, 218, 80, 65.00, 65.00, 1, ''),
(186, 219, NULL, 10.00, 20.00, 2, ''),
(187, 220, 46, 38.00, 76.00, 2, 'Arroz jap., Completo sem abacate e kani'),
(188, 220, 106, 6.00, 12.00, 2, ''),
(189, 221, 28, 33.00, 33.00, 1, ''),
(190, 222, 79, 55.00, 55.00, 1, ''),
(191, 222, 37, 18.00, 18.00, 1, 'Frito'),
(192, 223, NULL, 130.00, 130.00, 1, 'Trocar 1 dos temakis por uma porção pequena de shimeji'),
(193, 224, 85, 65.00, 130.00, 2, ''),
(194, 225, NULL, 130.00, 130.00, 1, ''),
(195, 225, 95, 10.00, 10.00, 1, ''),
(196, 226, 80, 65.00, 65.00, 1, ''),
(197, 226, 95, 10.00, 10.00, 1, ''),
(198, 226, 57, 35.00, 35.00, 1, ''),
(199, 227, 90, 150.00, 150.00, 1, ''),
(200, 228, NULL, 25.00, 25.00, 1, ''),
(201, 229, 85, 65.00, 65.00, 1, ''),
(203, 231, 89, 110.00, 110.00, 1, ''),
(204, 232, 79, 55.00, 55.00, 1, ''),
(208, 234, 49, 38.00, 38.00, 1, 'Arroz jap., Cream cheese, Batata, Tomate, Kani , Alface, Cenoura, Alga, Tare'),
(209, 234, 52, 32.00, 32.00, 1, ''),
(210, 234, 68, 16.00, 16.00, 1, ''),
(211, 234, NULL, 10.00, 20.00, 2, ''),
(212, 235, 126, 3.00, 6.00, 2, ''),
(213, 236, 89, 110.00, 110.00, 1, ''),
(214, 236, 37, 18.00, 36.00, 2, 'Vapor'),
(215, 236, 41, 16.00, 16.00, 1, ''),
(216, 236, 39, 14.00, 14.00, 1, ''),
(217, 237, 22, 35.00, 35.00, 1, ''),
(218, 238, 85, 65.00, 65.00, 1, ''),
(219, 239, 79, 55.00, 55.00, 1, ''),
(222, 241, 89, 110.00, 110.00, 1, 'sem tomate'),
(223, 242, 123, 6.00, 6.00, 1, ''),
(224, 243, 80, 65.00, 195.00, 3, ''),
(225, 243, 126, 3.00, 6.00, 2, ''),
(226, 244, 123, 6.00, 6.00, 1, ''),
(231, 246, NULL, 10.00, 20.00, 2, ''),
(232, 247, 81, 80.00, 80.00, 1, ''),
(236, 249, NULL, 10.00, 40.00, 4, ''),
(237, 250, 79, 55.00, 55.00, 1, ''),
(238, 251, 79, 55.00, 55.00, 1, ''),
(239, 251, 37, 18.00, 18.00, 1, ''),
(240, 251, 107, 8.00, 8.00, 1, ''),
(241, 251, 123, 6.00, 18.00, 3, ''),
(242, 251, 29, 45.00, 45.00, 1, ''),
(243, 252, 57, 35.00, 35.00, 1, ''),
(244, 252, 81, 80.00, 80.00, 1, ''),
(245, 252, 109, 15.00, 15.00, 1, ''),
(246, 253, 90, 150.00, 150.00, 1, ''),
(247, 254, 47, 38.00, 38.00, 1, 'Bifum, Couve, Batata, Sonomono, Manga, Alface, Alga, Tare'),
(248, 254, 22, 35.00, 35.00, 1, ''),
(249, 254, 106, 6.00, 6.00, 1, ''),
(250, 255, 46, 38.00, 38.00, 1, 'Arroz jap., Couve, Tare, Cebola, Manga, Alga, Sonomono, batata'),
(251, 256, NULL, 130.00, 130.00, 1, 'Colocar mais wasab e gengibre'),
(252, 257, 79, 55.00, 55.00, 1, ''),
(253, 257, 106, 6.00, 6.00, 1, ''),
(254, 258, 37, 18.00, 18.00, 1, ''),
(255, 259, 108, 8.00, 8.00, 1, ''),
(256, 260, NULL, 10.00, 120.00, 12, ''),
(257, 261, 85, 65.00, 65.00, 1, ''),
(258, 261, 144, 14.00, 14.00, 1, ''),
(259, 262, 149, 33.00, 33.00, 1, ''),
(262, 264, 85, 65.00, 65.00, 1, ''),
(263, 264, 95, 10.00, 10.00, 1, ''),
(264, 264, 107, 8.00, 8.00, 1, ''),
(265, 265, 85, 65.00, 65.00, 1, ''),
(266, 266, 79, 55.00, 55.00, 1, ''),
(267, 266, 52, 32.00, 32.00, 1, ''),
(268, 267, NULL, 10.00, 20.00, 2, ''),
(269, 268, 85, 65.00, 65.00, 1, ''),
(270, 269, NULL, 130.00, 130.00, 1, ''),
(271, 269, 95, 10.00, 10.00, 1, ''),
(272, 270, 89, 110.00, 110.00, 1, ''),
(273, 271, 95, 10.00, 10.00, 1, ''),
(274, 271, 92, 5.00, 10.00, 2, ''),
(275, 271, NULL, 130.00, 130.00, 1, 'Todo de salmão e fritar os 2 temakitos'),
(276, 271, 93, 10.00, 10.00, 1, ''),
(277, 272, 143, 30.00, 60.00, 2, ''),
(278, 272, 115, 6.00, 6.00, 1, ''),
(280, 274, 85, 65.00, 65.00, 1, ''),
(281, 275, 46, 38.00, 38.00, 1, ''),
(282, 276, 85, 65.00, 65.00, 1, ''),
(283, 277, 89, 110.00, 110.00, 1, ''),
(284, 278, 85, 65.00, 260.00, 4, 'Todos os combinados Grelhados'),
(285, 278, 94, 10.00, 20.00, 2, ''),
(286, 279, 89, 110.00, 110.00, 1, ''),
(287, 280, 80, 65.00, 65.00, 1, ''),
(288, 281, 89, 110.00, 110.00, 1, 'Sem shimeji e nada com cream cheese'),
(289, 281, 93, 10.00, 10.00, 1, ''),
(290, 282, 85, 65.00, 130.00, 2, ''),
(291, 283, 21, 55.00, 55.00, 1, ''),
(292, 283, 127, 4.00, 4.00, 1, ''),
(293, 283, 81, 80.00, 80.00, 1, 'Levar'),
(294, 284, 82, 105.00, 105.00, 1, ''),
(295, 284, 79, 55.00, 55.00, 1, 'Todo de salmão'),
(296, 284, 93, 10.00, 10.00, 1, ''),
(297, 285, 81, 80.00, 80.00, 1, ''),
(298, 286, 79, 55.00, 55.00, 1, ''),
(299, 286, 37, 18.00, 18.00, 1, ''),
(301, 288, 85, 65.00, 65.00, 1, ''),
(302, 289, 89, 110.00, 110.00, 1, ''),
(303, 290, 145, 25.00, 50.00, 2, ''),
(304, 291, 24, 35.00, 35.00, 1, ''),
(305, 291, 65, 16.00, 16.00, 1, '');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id_produto` int(11) NOT NULL,
  `nome` varchar(255) DEFAULT NULL,
  `categoria` enum('prato quente','entrada','poke','temaki','hot roll','hossomaki','uramaki','especial','combinado','sobremesa','refrigerante','cerveja','agua','suco','promocao') DEFAULT NULL,
  `valor` float(10,2) DEFAULT NULL,
  `descricao` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id_produto`, `nome`, `categoria`, `valor`, `descricao`) VALUES
(21, 'Bentô box teppan de salmão', 'prato quente', 55.00, ''),
(22, 'Bentô box de tilápia', 'prato quente', 35.00, ''),
(23, 'Bentô box de yakisoba ', 'prato quente', 35.00, ''),
(24, 'Bentô box de shimeji', 'prato quente', 35.00, ''),
(25, 'Bentô box de frango xadrez', 'prato quente', 35.00, ''),
(26, 'Bentô box de frango com laranja', 'prato quente', 35.00, ''),
(27, 'Lombo agridoce', 'prato quente', 33.00, ''),
(28, 'Frango com laranja', 'prato quente', 33.00, ''),
(29, 'Peixe frito', 'prato quente', 45.00, ''),
(30, 'Frango xadez', 'prato quente', 33.00, ''),
(34, 'Ceviche de tilápia', 'entrada', 40.00, ''),
(35, 'Ceviche de salmão', 'entrada', 65.00, ''),
(36, 'Shimeji na manteiga', 'entrada', 35.00, ''),
(37, 'Guioza ', 'entrada', 18.00, ''),
(38, 'Harumaki tradicional', 'entrada', 14.00, ''),
(39, 'Harumaki 2 queijos', 'entrada', 14.00, ''),
(40, 'Harumaki vegetariano', 'entrada', 14.00, ''),
(41, 'Harumaki de camarão ', 'entrada', 16.00, ''),
(42, 'Sonomono', 'entrada', 8.00, ''),
(43, 'Oniguiri', 'entrada', 10.00, ''),
(44, 'Tartare', 'entrada', 30.00, ''),
(45, 'Poke só salmão ', 'poke', 38.00, ''),
(46, 'Poke salmão filadélfia ', 'poke', 38.00, ''),
(47, 'Poke shimeji', 'poke', 38.00, ''),
(48, 'Poke tilápia crisp', 'poke', 38.00, ''),
(49, 'Poke camarão crisp', 'poke', 38.00, ''),
(50, 'Poke frango crisp', 'poke', 38.00, ''),
(51, 'Acrécimo de proteína ', 'poke', 12.00, ''),
(52, 'Temaki filadélfia', 'temaki', 32.00, ''),
(53, 'Temaki só salmão ', 'temaki', 33.00, ''),
(54, 'Temaki salmão crisp', 'temaki', 33.00, ''),
(55, 'Temaki camarão crisp', 'temaki', 33.00, ''),
(56, 'Temaki de shimeji', 'temaki', 30.00, ''),
(57, 'Temaki hot ', 'temaki', 35.00, ''),
(58, 'Fritar temaki ', 'temaki', 5.00, ''),
(59, 'Temaki sem arroz', 'temaki', 10.00, ''),
(60, 'Mini hot ', 'hot roll', 18.00, ''),
(61, 'Hot roll', 'hot roll', 20.00, ''),
(62, 'Ebi hot ', 'hot roll', 22.00, ''),
(63, 'Super hot ', 'hot roll', 50.00, ''),
(64, 'Hossomaki de kani ', 'hossomaki', 14.00, ''),
(65, 'Hossomaki de salmão', 'hossomaki', 16.00, ''),
(66, 'Hossomaki de Pepino', 'hossomaki', 14.00, ''),
(67, 'Hossomaki de salmão grelhado', 'hossomaki', 18.00, ''),
(68, 'Uramaki de salmão filadélfia', 'uramaki', 16.00, ''),
(69, 'Uramaki de kani', 'uramaki', 18.00, ''),
(70, 'Uramaki de camarão crisp', 'uramaki', 18.00, ''),
(71, 'Uramaki de salmão grelhado', 'uramaki', 18.00, ''),
(72, 'Sashimi de salmão ', 'especial', 25.00, ''),
(73, 'Sashimi de tilápia', 'especial', 20.00, ''),
(74, 'Jyo de salmão', 'especial', 20.00, ''),
(75, 'Jyo massaricado', 'especial', 25.00, ''),
(76, 'Ebi jyo', 'especial', 25.00, ''),
(77, 'Dragon de salmão', 'especial', 23.00, ''),
(78, 'Dragon de shimeji', 'especial', 23.00, ''),
(79, 'Combinado 1', 'combinado', 55.00, ''),
(80, 'Combinado 2', 'combinado', 65.00, ''),
(81, 'Combinado 3', 'combinado', 80.00, ''),
(82, 'Combinado 4', 'combinado', 105.00, ''),
(83, 'Combiando 5', 'combinado', 130.00, ''),
(84, 'Combinado 6', 'combinado', 120.00, ''),
(85, 'Combiando 40 peças (especial)', 'combinado', 65.00, ''),
(86, 'Hiroshima', 'combinado', 100.00, ''),
(87, 'Express', 'combinado', 65.00, ''),
(88, 'Combiando de 15 peças', 'combinado', 40.00, ''),
(89, 'Rodízio Delivery', 'combinado', 110.00, ''),
(90, 'Rodízio Casal', 'combinado', 150.00, ''),
(91, 'Rodana do rodízio', 'combinado', 35.00, ''),
(92, 'Fritar o temaki ', 'combinado', 5.00, ''),
(93, 'Combinado todo salmão ', 'combinado', 10.00, ''),
(94, 'Combinado sem nada cru', 'combinado', 10.00, ''),
(95, 'Acrécimo de hot', 'combinado', 10.00, ''),
(96, 'Promo hot', 'promocao', 50.00, ''),
(97, 'Yakisoba vegetariano (com guioza)', 'promocao', 38.00, ''),
(98, 'Yakisoba tradicional (com guioza)', 'promocao', 38.00, ''),
(100, 'Frango com laranja (com guiza)', 'promocao', 38.00, ''),
(101, 'Frango xadez (com guioza)', 'promocao', 38.00, ''),
(102, 'Lombo agridoce (com guioza)', 'promocao', 38.00, ''),
(103, 'Harumaki de banana com chocolate', 'sobremesa', 14.00, ''),
(104, 'Hot roll de banana com chocolate', 'sobremesa', 14.00, ''),
(105, 'Coca lata normal', 'refrigerante', 6.00, ''),
(106, 'Coca lata zero', 'refrigerante', 6.00, ''),
(107, 'Coca 600ml normal', 'refrigerante', 8.00, ''),
(108, 'Coca 600ml zero', 'refrigerante', 8.00, ''),
(109, 'Coca 1,5L normal', 'refrigerante', 15.00, ''),
(110, 'Coca 1,5L zero', 'refrigerante', 15.00, ''),
(111, 'Guaraná lata normal', 'refrigerante', 6.00, ''),
(112, 'Guaraná lata zero', 'refrigerante', 6.00, ''),
(113, 'Guaraná 1L ', 'refrigerante', 7.00, ''),
(114, 'Fanta lata (laranja)', 'refrigerante', 6.00, ''),
(115, 'Fanta lata (uva)', 'refrigerante', 6.00, ''),
(116, 'Tonica lata normal', 'refrigerante', 6.00, ''),
(117, 'Tonica lata zero ', 'refrigerante', 6.00, ''),
(118, 'Sprite lata ', 'refrigerante', 6.00, ''),
(119, 'H2O limão 500ml ', 'refrigerante', 7.00, ''),
(120, 'H2O limoneto 500ml ', 'refrigerante', 7.00, ''),
(121, 'Brahma lata', 'cerveja', 6.00, ''),
(122, 'Skol lata', 'cerveja', 6.00, ''),
(123, 'Antartica lata', 'cerveja', 6.00, ''),
(124, 'Amistel lata', 'cerveja', 6.00, ''),
(125, 'Heniken', 'cerveja', 9.00, ''),
(126, 'Aguá sem gás', 'agua', 3.00, ''),
(127, 'Aguá com gás', 'agua', 4.00, ''),
(128, 'Suco delvale lata (uva)', 'suco', 7.00, ''),
(129, 'Suco delvale lata (pecego)', 'suco', 7.00, ''),
(130, 'Suco de 1,3L (laranja)', 'suco', 12.00, ''),
(131, 'Suco de 1,3L (uva)', 'suco', 12.00, ''),
(141, 'Oniguiri (Shimeji)', 'entrada', 10.00, ''),
(142, 'Oniguiri (salmão)', 'entrada', 10.00, ''),
(143, 'Promoção de Oniguiri', 'promocao', 30.00, ''),
(144, 'Hot roll Doce ', 'hot roll', 14.00, ''),
(145, 'Yakisoba tradicional P', 'prato quente', 25.00, ''),
(146, 'Yakisoba vegetariano P', 'prato quente', 22.00, ''),
(147, 'Yakisoba de camarão P', 'prato quente', 37.00, ''),
(148, 'Yakisoba Vegetariano M', 'prato quente', 33.00, ''),
(149, 'Yakisoba tradicional M', 'prato quente', 33.00, '');

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas`
--

CREATE TABLE `vendas` (
  `id_venda` int(11) NOT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_endereco_cliente` int(11) DEFAULT NULL,
  `id_produto` int(11) DEFAULT NULL,
  `data` datetime NOT NULL DEFAULT current_timestamp(),
  `total` float(10,2) DEFAULT NULL,
  `forma_pagamento` enum('dinheiro','cartao','pix','fiado','ifood') NOT NULL,
  `obs_pagamento` varchar(255) DEFAULT NULL,
  `tipo_entrega` enum('entregar','retirada') NOT NULL,
  `status` enum('criado','aceito','preparando','pronto','saiu_para_entrega','entregue') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `vendas`
--

INSERT INTO `vendas` (`id_venda`, `id_cliente`, `id_endereco_cliente`, `id_produto`, `data`, `total`, `forma_pagamento`, `obs_pagamento`, `tipo_entrega`, `status`) VALUES
(115, 40, 37, NULL, '2026-10-29 17:51:25', 86.00, 'pix', '', 'entregar', 'entregue'),
(116, 41, 38, NULL, '2026-10-29 17:54:00', 44.00, 'pix', 'Poke: arroz jap., couve, tomate, cebola, sonomnono, abacate, kani, alga, tare', 'entregar', 'entregue'),
(117, 42, 39, NULL, '2026-10-29 18:05:16', 181.00, 'pix', '', 'entregar', 'entregue'),
(118, 43, 40, NULL, '2026-10-29 18:55:18', 75.00, 'pix', '', 'entregar', 'entregue'),
(119, 44, 41, NULL, '2026-10-29 19:33:44', 111.00, 'fiado', '', 'entregar', 'entregue'),
(120, 45, NULL, NULL, '2026-10-29 19:42:22', 100.00, 'dinheiro', '', 'retirada', 'entregue'),
(121, 46, 42, NULL, '2026-10-29 20:51:17', 71.00, 'dinheiro', '', 'entregar', 'entregue'),
(122, 47, NULL, NULL, '2026-10-30 17:21:09', 20.00, 'dinheiro', 'O cliente vai vir retirar as 22:40', 'retirada', 'entregue'),
(123, 48, 43, NULL, '2026-10-30 17:27:53', 71.00, 'dinheiro', 'Combinado sem os hots', 'entregar', 'entregue'),
(124, 49, NULL, NULL, '2026-10-30 18:28:26', 110.00, 'dinheiro', '', 'retirada', 'entregue'),
(125, 50, 44, NULL, '2026-10-30 18:34:41', 81.00, 'dinheiro', '', 'entregar', 'entregue'),
(126, 51, 45, NULL, '2026-10-30 18:39:06', 116.00, 'cartao', '', 'entregar', 'entregue'),
(127, 28, NULL, NULL, '2026-10-30 18:40:35', 106.00, 'dinheiro', '', 'retirada', 'entregue'),
(128, 52, 46, NULL, '2026-10-30 18:55:02', 116.00, 'pix', 'Sem tomate', 'entregar', 'entregue'),
(129, 53, 47, NULL, '2026-10-30 19:21:11', 158.00, 'cartao', 'Poke(1): Arroz jap., manga, sonomono, shoyo, tarê     Poke(3): Arroz jap., couve, batata, sonomono, manga, tomate, shoyo, tarê', 'entregar', 'entregue'),
(130, 54, 48, NULL, '2026-10-30 19:35:52', 90.00, 'pix', '', 'entregar', 'entregue'),
(131, 55, 49, NULL, '2026-10-30 19:37:03', 71.00, 'pix', '', 'entregar', 'entregue'),
(132, 56, 50, NULL, '2026-10-30 19:40:33', 151.00, 'dinheiro', '', 'entregar', 'entregue'),
(133, 57, 51, NULL, '2026-10-30 19:56:59', 66.00, 'cartao', '', 'entregar', 'entregue'),
(134, 58, NULL, NULL, '2026-10-30 20:02:57', 55.00, 'dinheiro', '', 'retirada', 'entregue'),
(135, 59, 52, NULL, '2026-10-30 20:10:14', 71.00, 'dinheiro', '', 'entregar', 'entregue'),
(136, 60, 53, NULL, '2026-10-30 20:12:02', 50.00, 'ifood', 'Poke: Bifum, cream cheese, couve, sonomono, kani, cenoura, shoyo', 'entregar', 'entregue'),
(137, 61, NULL, NULL, '2026-10-30 20:28:45', 120.00, 'dinheiro', '', 'retirada', 'entregue'),
(138, 62, 54, NULL, '2026-10-30 20:47:59', 46.00, 'pix', 'Sem nada Doce', 'entregar', 'entregue'),
(139, 63, 55, NULL, '2026-10-30 20:57:05', 44.00, 'ifood', 'Poke: Arroz jap., cream cheese, couve, batata, tomate, sonomono, cebola, manga, kani , alga, shhoyo, ponzo,tare', 'entregar', 'entregue'),
(140, 64, NULL, NULL, '2026-10-30 21:00:08', 32.00, 'cartao', '', 'retirada', 'entregue'),
(141, 28, NULL, NULL, '2026-10-30 21:02:19', 58.00, 'pix', 'Poke: Arroz Jap., Completo sem alface', 'retirada', 'entregue'),
(142, 65, 56, NULL, '2026-10-30 21:04:55', 41.00, 'ifood', '', 'entregar', 'entregue'),
(143, 66, 57, NULL, '2026-10-30 21:20:08', 79.00, 'cartao', '', 'entregar', 'entregue'),
(144, 67, 58, NULL, '2026-10-30 21:30:52', 94.00, 'pix', '', 'entregar', 'entregue'),
(145, 28, NULL, NULL, '2026-10-30 22:04:40', 110.00, 'dinheiro', '', 'retirada', 'entregue'),
(147, 68, 59, NULL, '2026-10-31 17:41:58', 36.00, 'ifood', '', 'entregar', 'entregue'),
(148, 69, 60, NULL, '2026-10-31 17:44:54', 104.00, 'cartao', '', 'entregar', 'entregue'),
(149, 28, NULL, NULL, '2026-10-31 17:45:44', 24.00, 'dinheiro', '', 'retirada', 'entregue'),
(150, 70, 61, NULL, '2026-10-31 17:58:13', 71.00, 'cartao', '', 'entregar', 'entregue'),
(153, 71, 62, NULL, '2026-10-31 18:37:42', 71.00, 'cartao', '', 'entregar', 'entregue'),
(155, 72, NULL, NULL, '2026-10-31 18:41:51', 135.00, 'dinheiro', '', 'retirada', 'entregue'),
(156, 28, NULL, NULL, '2026-10-31 18:47:49', 15.00, 'dinheiro', '', 'retirada', 'entregue'),
(159, 73, 63, NULL, '2026-10-31 18:56:24', 71.00, 'pix', '', 'entregar', 'entregue'),
(160, 28, NULL, NULL, '2026-10-31 18:59:48', 12.00, 'cartao', '', 'retirada', 'entregue'),
(161, 28, NULL, NULL, '2026-10-31 19:07:08', 24.00, 'dinheiro', '', 'retirada', 'entregue'),
(162, 74, 64, NULL, '2026-10-31 19:08:33', 41.00, 'pix', '', 'entregar', 'entregue'),
(163, 75, 65, NULL, '2026-10-31 19:23:34', 61.00, 'cartao', '', 'entregar', 'entregue'),
(164, 76, 66, NULL, '2026-10-31 19:46:11', 61.00, 'ifood', '', 'entregar', 'entregue'),
(165, 28, NULL, NULL, '2026-10-31 20:21:59', 6.00, 'cartao', '', 'retirada', 'entregue'),
(166, 28, NULL, NULL, '2026-10-31 20:30:28', 33.00, 'dinheiro', '', 'retirada', 'entregue'),
(167, 77, 67, NULL, '2026-10-31 21:28:01', 61.00, 'cartao', '', 'entregar', 'entregue'),
(168, 78, 68, NULL, '2026-10-31 21:30:46', 71.00, 'cartao', '', 'entregar', 'entregue'),
(169, 28, NULL, NULL, '2026-10-31 21:58:13', 12.00, 'cartao', '', 'retirada', 'entregue'),
(170, 28, NULL, NULL, '2026-10-31 22:01:20', 65.00, 'dinheiro', '', 'retirada', 'entregue'),
(172, 61, NULL, NULL, '2026-10-31 22:31:11', 52.00, 'dinheiro', '', 'retirada', 'entregue'),
(174, 79, 69, NULL, '2026-11-01 18:44:41', 101.00, 'pix', '', 'entregar', 'entregue'),
(175, 80, 70, NULL, '2026-11-01 19:01:55', 116.00, 'cartao', '', 'entregar', 'entregue'),
(176, 81, 71, NULL, '2026-11-01 19:13:16', 71.00, 'cartao', '', 'entregar', 'entregue'),
(177, 28, NULL, NULL, '2026-11-01 19:22:37', 76.00, 'cartao', '', 'retirada', 'entregue'),
(178, 82, 72, NULL, '2026-11-01 19:46:24', 66.00, 'fiado', '', 'entregar', 'entregue'),
(179, 83, 73, NULL, '2026-11-01 19:51:34', 81.00, 'cartao', '', 'entregar', 'entregue'),
(180, 84, 74, NULL, '2026-11-01 19:58:28', 71.00, 'cartao', '', 'entregar', 'entregue'),
(181, 85, 75, NULL, '2026-11-01 20:07:00', 71.00, 'pix', '', 'entregar', 'entregue'),
(182, 86, 76, NULL, '2026-11-01 20:42:53', 41.00, 'pix', '', 'entregar', 'entregue'),
(183, 87, 77, NULL, '2026-11-01 21:12:20', 38.00, 'pix', '', 'entregar', 'entregue'),
(184, 28, NULL, NULL, '2026-11-01 21:13:31', 50.00, 'cartao', '', 'retirada', 'entregue'),
(185, 28, NULL, NULL, '2026-11-01 21:21:48', 13.00, 'dinheiro', '', 'retirada', 'entregue'),
(186, 88, 78, NULL, '2026-11-01 21:36:29', 71.00, 'cartao', '', 'entregar', 'entregue'),
(187, 89, 79, NULL, '2026-11-01 21:54:03', 44.00, 'dinheiro', '', 'entregar', 'entregue'),
(188, 28, NULL, NULL, '2026-11-01 22:08:38', 6.00, 'dinheiro', '', 'retirada', 'entregue'),
(189, 28, NULL, NULL, '2026-11-01 22:09:50', 6.00, 'dinheiro', '', 'retirada', 'entregue'),
(190, 90, 80, NULL, '2026-11-02 17:05:02', 176.00, 'pix', 'trocar shimeji e guioza por huramaki de queijo', 'entregar', 'entregue'),
(191, 91, 81, NULL, '2026-11-02 18:26:51', 144.00, 'cartao', '', 'entregar', 'entregue'),
(192, 92, 82, NULL, '2026-11-02 18:32:41', 31.00, 'pix', '', 'entregar', 'entregue'),
(193, 93, 83, NULL, '2026-11-02 18:56:40', 116.00, 'pix', '', 'entregar', 'entregue'),
(195, 95, 85, NULL, '2026-11-02 19:03:44', 116.00, 'cartao', '', 'entregar', 'entregue'),
(196, 94, 86, NULL, '2026-11-02 19:15:07', 136.00, 'cartao', '', 'entregar', 'entregue'),
(197, 58, 87, NULL, '2026-11-02 19:18:46', 71.00, 'pix', '', 'entregar', 'entregue'),
(198, 96, 88, NULL, '2026-11-02 19:22:12', 121.00, 'cartao', '', 'entregar', 'entregue'),
(199, 97, 89, NULL, '2026-11-02 19:25:29', 171.00, 'dinheiro', 'troco p 200', 'entregar', 'entregue'),
(200, 98, 90, NULL, '2026-11-02 19:29:14', 71.00, 'pix', '', 'entregar', 'entregue'),
(201, 99, 91, NULL, '2026-11-02 19:50:13', 71.00, 'cartao', '', 'entregar', 'entregue'),
(202, 100, 92, NULL, '2026-11-02 20:14:33', 26.00, 'pix', '', 'entregar', 'entregue'),
(203, 28, NULL, NULL, '2026-11-02 20:37:59', 20.00, 'dinheiro', '', 'retirada', 'entregue'),
(204, 101, 93, NULL, '2026-11-03 19:08:13', 71.00, 'pix', '', 'entregar', 'entregue'),
(205, 28, NULL, NULL, '2026-11-03 19:09:23', 20.00, 'dinheiro', '', 'retirada', 'entregue'),
(206, 102, 94, NULL, '2026-11-03 19:46:17', 71.00, 'pix', '', 'entregar', 'entregue'),
(208, 104, 95, NULL, '2026-11-03 20:07:47', 71.00, 'dinheiro', '', 'entregar', 'entregue'),
(209, 105, 96, NULL, '2026-11-03 20:11:32', 37.00, 'cartao', '', 'entregar', 'entregue'),
(211, 106, 97, NULL, '2026-11-05 16:39:23', 51.00, 'pix', '', 'entregar', 'entregue'),
(212, 107, NULL, NULL, '2026-11-05 18:43:00', 70.00, 'dinheiro', '', 'retirada', 'entregue'),
(213, 108, 98, NULL, '2026-11-05 18:53:33', 59.00, 'cartao', '', 'entregar', 'entregue'),
(214, 109, 99, NULL, '2026-11-05 19:00:34', 91.00, 'pix', '', 'entregar', 'entregue'),
(215, 28, NULL, NULL, '2026-11-05 19:01:06', 14.00, 'dinheiro', '', 'retirada', 'entregue'),
(216, 110, 100, NULL, '2026-11-05 19:21:15', 99.00, 'cartao', '', 'entregar', 'entregue'),
(217, 111, NULL, NULL, '2026-11-05 19:29:16', 48.00, 'dinheiro', '', 'retirada', 'entregue'),
(218, 112, 101, NULL, '2026-11-05 19:41:57', 71.00, 'cartao', '', 'entregar', 'entregue'),
(219, 47, NULL, NULL, '2026-11-05 20:13:17', 20.00, 'dinheiro', 'Não precisa de shoyo', 'retirada', 'entregue'),
(220, 113, 102, NULL, '2026-11-05 20:19:32', 94.00, 'pix', '', 'entregar', 'entregue'),
(221, 114, 103, NULL, '2026-11-05 20:27:02', 39.00, 'ifood', '', 'entregar', 'entregue'),
(222, 115, 104, NULL, '2026-11-05 20:52:37', 79.00, 'cartao', '', 'entregar', 'entregue'),
(223, 116, NULL, NULL, '2026-11-06 17:20:33', 130.00, 'dinheiro', 'O cliente vai vir retirar as 21:00', 'retirada', 'entregue'),
(224, 117, 105, NULL, '2026-11-06 17:58:55', 136.00, 'cartao', '', 'entregar', 'entregue'),
(225, 118, NULL, NULL, '2026-11-06 18:40:27', 140.00, 'dinheiro', '', 'retirada', 'entregue'),
(226, 119, 106, NULL, '2026-11-06 18:43:40', 116.00, 'cartao', '', 'entregar', 'entregue'),
(227, 120, NULL, NULL, '2026-11-06 18:53:51', 150.00, 'dinheiro', '', 'retirada', 'entregue'),
(228, 28, NULL, NULL, '2026-11-06 18:56:48', 25.00, 'dinheiro', '', 'retirada', 'entregue'),
(229, 121, 107, NULL, '2026-11-06 19:00:50', 71.00, 'cartao', '', 'entregar', 'entregue'),
(231, 123, 108, NULL, '2026-11-06 19:20:37', 116.00, 'cartao', '', 'entregar', 'entregue'),
(232, 75, 65, NULL, '2026-11-06 19:21:14', 61.00, 'cartao', '', 'entregar', 'entregue'),
(234, 124, NULL, NULL, '2026-11-06 19:29:30', 106.00, 'ifood', '', 'retirada', 'entregue'),
(235, 28, NULL, NULL, '2026-11-06 19:33:44', 6.00, 'pix', '', 'retirada', 'entregue'),
(236, 125, NULL, NULL, '2026-11-06 19:37:38', 176.00, 'dinheiro', '', 'retirada', 'entregue'),
(237, 126, 109, NULL, '2026-11-06 19:41:06', 41.00, 'pix', '', 'entregar', 'entregue'),
(238, 127, 110, NULL, '2026-11-06 19:47:38', 71.00, 'dinheiro', '', 'entregar', 'entregue'),
(239, 128, 111, NULL, '2026-11-06 19:52:45', 61.00, 'cartao', '', 'entregar', 'entregue'),
(241, 52, 46, NULL, '2026-11-06 20:00:46', 116.00, 'pix', '', 'entregar', 'entregue'),
(242, 28, NULL, NULL, '2026-11-06 20:02:45', 6.00, 'dinheiro', '', 'retirada', 'entregue'),
(243, 122, NULL, NULL, '2026-11-06 20:16:20', 201.00, 'dinheiro', '', 'retirada', 'entregue'),
(244, 28, NULL, NULL, '2026-11-06 20:25:43', 6.00, 'cartao', '', 'retirada', 'entregue'),
(246, 47, NULL, NULL, '2026-11-06 20:35:20', 20.00, 'cartao', '', 'retirada', 'entregue'),
(247, 130, 113, NULL, '2026-11-06 20:37:37', 86.00, 'pix', '', 'entregar', 'entregue'),
(249, 28, NULL, NULL, '2026-11-06 20:50:16', 40.00, 'dinheiro', '', 'retirada', 'entregue'),
(250, 131, 114, NULL, '2026-11-06 20:56:22', 61.00, 'cartao', '', 'entregar', 'entregue'),
(251, 64, NULL, NULL, '2026-11-06 20:59:48', 144.00, 'dinheiro', '', 'retirada', 'entregue'),
(252, 61, NULL, NULL, '2026-11-06 21:02:45', 130.00, 'dinheiro', '', 'retirada', 'entregue'),
(253, 132, 115, NULL, '2026-11-06 21:10:21', 156.00, 'cartao', '', 'entregar', 'entregue'),
(254, 133, 116, NULL, '2026-11-06 21:16:13', 85.00, 'ifood', '', 'entregar', 'entregue'),
(255, 134, NULL, NULL, '2026-11-06 21:47:53', 38.00, 'dinheiro', '', 'retirada', 'entregue'),
(256, 135, NULL, NULL, '2026-11-06 21:51:48', 130.00, 'dinheiro', '', 'retirada', 'entregue'),
(257, 136, NULL, NULL, '2026-11-06 21:59:26', 61.00, 'dinheiro', '', 'retirada', 'entregue'),
(258, 28, NULL, NULL, '2026-11-06 22:12:42', 18.00, 'dinheiro', '', 'retirada', 'entregue'),
(259, 28, NULL, NULL, '2026-11-06 23:00:20', 8.00, 'dinheiro', '', 'retirada', 'entregue'),
(260, 137, 117, NULL, '2026-11-07 16:19:18', 126.00, 'pix', '', 'entregar', 'entregue'),
(261, 138, 118, NULL, '2026-11-07 17:02:27', 85.00, 'pix', '', 'entregar', 'entregue'),
(262, 139, 119, NULL, '2026-11-07 17:26:47', 39.00, 'cartao', '', 'entregar', 'entregue'),
(264, 69, 60, NULL, '2026-11-07 17:35:14', 89.00, 'pix', '', 'entregar', 'entregue'),
(265, 141, 121, NULL, '2026-11-07 17:40:44', 71.00, 'cartao', '', 'entregar', 'entregue'),
(266, 142, 122, NULL, '2026-11-07 18:10:46', 93.00, 'ifood', '', 'entregar', 'entregue'),
(267, 47, NULL, NULL, '2026-11-07 18:24:03', 20.00, 'dinheiro', '', 'retirada', 'entregue'),
(268, 143, 123, NULL, '2026-11-07 18:25:29', 71.00, 'cartao', '', 'entregar', 'entregue'),
(269, 144, NULL, NULL, '2026-11-07 18:31:57', 140.00, 'dinheiro', '', 'retirada', 'entregue'),
(270, 145, 124, NULL, '2026-11-07 18:33:38', 116.00, 'cartao', '', 'entregar', 'entregue'),
(271, 146, 125, NULL, '2026-11-07 18:42:42', 166.00, 'pix', '', 'entregar', 'entregue'),
(272, 140, 120, NULL, '2026-11-07 18:51:08', 72.00, 'dinheiro', '', 'entregar', 'entregue'),
(274, 70, 61, NULL, '2026-11-07 19:10:02', 71.00, 'cartao', '', 'entregar', 'entregue'),
(275, 147, 126, NULL, '2026-11-07 19:12:43', 44.00, 'cartao', '', 'entregar', 'entregue'),
(276, 148, 127, NULL, '2026-11-07 19:23:14', 71.00, 'pix', '', 'entregar', 'entregue'),
(277, 28, NULL, NULL, '2026-11-07 19:25:12', 110.00, 'dinheiro', 'Cintia', 'retirada', 'entregue'),
(278, 149, 128, NULL, '2026-11-07 19:42:14', 286.00, 'cartao', '', 'entregar', 'entregue'),
(279, 150, 129, NULL, '2026-11-07 19:45:02', 116.00, 'cartao', '', 'entregar', 'entregue'),
(280, 151, 130, NULL, '2026-11-07 19:47:33', 71.00, 'ifood', '', 'entregar', 'entregue'),
(281, 152, 131, NULL, '2026-11-07 19:58:33', 126.00, 'cartao', '', 'entregar', 'entregue'),
(282, 153, 132, NULL, '2026-11-07 20:02:18', 136.00, 'cartao', '', 'entregar', 'entregue'),
(283, 61, NULL, NULL, '2026-11-07 20:11:36', 139.00, 'dinheiro', '', 'retirada', 'entregue'),
(284, 154, 133, NULL, '2026-11-07 20:17:50', 176.00, 'dinheiro', 'Troco para 200,00', 'entregar', 'entregue'),
(285, 155, 134, NULL, '2026-11-07 20:26:16', 86.00, 'pix', '', 'entregar', 'entregue'),
(286, 156, 135, NULL, '2026-11-07 20:35:18', 79.00, 'ifood', '', 'entregar', 'entregue'),
(288, 28, NULL, NULL, '2026-11-07 20:43:10', 65.00, 'dinheiro', '', 'retirada', 'entregue'),
(289, 59, 52, NULL, '2026-11-07 20:48:58', 116.00, 'cartao', '', 'entregar', 'entregue'),
(290, 71, 62, NULL, '2026-11-07 20:53:37', 56.00, 'dinheiro', '', 'entregar', 'entregue'),
(291, 157, 136, NULL, '2026-11-07 20:58:03', 57.00, 'dinheiro', 'Troco para 100,00', 'entregar', 'entregue');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id_cliente`),
  ADD KEY `id_endereco_cliente` (`id_endereco_cliente`);

--
-- Índices de tabela `enderecos_cliente`
--
ALTER TABLE `enderecos_cliente`
  ADD PRIMARY KEY (`id_endereco_cliente`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Índices de tabela `enderecos_fornecedor`
--
ALTER TABLE `enderecos_fornecedor`
  ADD PRIMARY KEY (`id_endereco_fornecedor`);

--
-- Índices de tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  ADD PRIMARY KEY (`id_fornecedor`),
  ADD KEY `id_endereco_fornecedor` (`id_endereco_fornecedor`);

--
-- Índices de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD PRIMARY KEY (`id_item`),
  ADD KEY `id_venda` (`id_venda`),
  ADD KEY `id_produto` (`id_produto`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id_produto`);

--
-- Índices de tabela `vendas`
--
ALTER TABLE `vendas`
  ADD PRIMARY KEY (`id_venda`),
  ADD KEY `id_cliente` (`id_cliente`),
  ADD KEY `id_produto` (`id_produto`),
  ADD KEY `id_endereco_cliente` (`id_endereco_cliente`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=158;

--
-- AUTO_INCREMENT de tabela `enderecos_cliente`
--
ALTER TABLE `enderecos_cliente`
  MODIFY `id_endereco_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT de tabela `enderecos_fornecedor`
--
ALTER TABLE `enderecos_fornecedor`
  MODIFY `id_endereco_fornecedor` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  MODIFY `id_fornecedor` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=306;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id_produto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=150;

--
-- AUTO_INCREMENT de tabela `vendas`
--
ALTER TABLE `vendas`
  MODIFY `id_venda` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=292;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `clientes`
--
ALTER TABLE `clientes`
  ADD CONSTRAINT `clientes_ibfk_1` FOREIGN KEY (`id_endereco_cliente`) REFERENCES `enderecos_cliente` (`id_endereco_cliente`);

--
-- Restrições para tabelas `enderecos_cliente`
--
ALTER TABLE `enderecos_cliente`
  ADD CONSTRAINT `id_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`);

--
-- Restrições para tabelas `fornecedores`
--
ALTER TABLE `fornecedores`
  ADD CONSTRAINT `fornecedores_ibfk_1` FOREIGN KEY (`id_endereco_fornecedor`) REFERENCES `enderecos_fornecedor` (`id_endereco_fornecedor`);

--
-- Restrições para tabelas `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD CONSTRAINT `itens_venda_ibfk_1` FOREIGN KEY (`id_venda`) REFERENCES `vendas` (`id_venda`),
  ADD CONSTRAINT `itens_venda_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`);

--
-- Restrições para tabelas `vendas`
--
ALTER TABLE `vendas`
  ADD CONSTRAINT `id_endereco_cliente` FOREIGN KEY (`id_endereco_cliente`) REFERENCES `enderecos_cliente` (`id_endereco_cliente`),
  ADD CONSTRAINT `vendas_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  ADD CONSTRAINT `vendas_ibfk_2` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
