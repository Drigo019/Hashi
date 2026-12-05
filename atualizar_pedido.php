
<?php
session_start();
require_once 'conexao.php';

mysqli_set_charset($conexao, "utf8mb4");

function escapar($valor) {
    return htmlspecialchars((string)($valor ?? ''), ENT_QUOTES, 'UTF-8');
}

function encerrarErro($mensagem) {
    echo "<div style='font-family:Arial;padding:30px;color:#990000;'>";
    echo "<h2>Não foi possível atualizar o pedido</h2>";
    echo "<p>" . escapar($mensagem) . "</p>";
    echo "<a href='ver_pedidos.php'>Voltar para os pedidos</a>";
    echo "</div>";
    exit;
}

$id_venda = filter_input(INPUT_GET, 'id_venda', FILTER_VALIDATE_INT);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id_venda = filter_input(INPUT_POST, 'id_venda', FILTER_VALIDATE_INT);
}

if (!$id_venda || $id_venda <= 0) {
    encerrarErro("Número do pedido inválido.");
}

/* =====================================================
   SALVAR ALTERAÇÕES
===================================================== */

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $nome = trim($_POST['nome'] ?? '');
    $telefone = trim($_POST['telefone'] ?? '');

    $tipo_entrega = $_POST['tipo_entrega'] ?? 'retirada';

    $rua = trim($_POST['rua'] ?? '');
    $numero = (int)($_POST['numero'] ?? 0);
    $bairro = trim($_POST['bairro'] ?? '');
    $obs_entrega = trim($_POST['obs_entrega'] ?? '');

    $forma_pagamento = $_POST['form_pag'] ?? '';
    $obs_pagamento = trim($_POST['obs_pagamento'] ?? '');

    $itensJson = $_POST['itens'] ?? '';
    $itens = json_decode($itensJson, true);

    $formasPermitidas = [
        'dinheiro',
        'cartao',
        'pix',
        'fiado',
        'ifood'
    ];

    if ($nome === '' || $telefone === '') {
        encerrarErro("Preencha o nome e o telefone do cliente.");
    }

    if (!in_array($tipo_entrega, ['entregar', 'retirada'], true)) {
        encerrarErro("Tipo de entrega inválido.");
    }

    if (!in_array($forma_pagamento, $formasPermitidas, true)) {
        encerrarErro("Forma de pagamento inválida.");
    }

    if (!is_array($itens) || empty($itens)) {
        encerrarErro("Adicione pelo menos um produto ao pedido.");
    }

    if (
        $tipo_entrega === 'entregar' &&
        ($rua === '' || $numero <= 0 || $bairro === '')
    ) {
        encerrarErro("Preencha rua, número e bairro para a entrega.");
    }

    try {

        mysqli_begin_transaction($conexao);

        /* ---------------------------------------------
           BUSCAR PEDIDO
        --------------------------------------------- */

        $stmt = mysqli_prepare(
            $conexao,
            "SELECT id_cliente, id_endereco_cliente
             FROM vendas
             WHERE id_venda = ?
             FOR UPDATE"
        );

        mysqli_stmt_bind_param($stmt, "i", $id_venda);
        mysqli_stmt_execute($stmt);

        $resultado = mysqli_stmt_get_result($stmt);
        $venda = mysqli_fetch_assoc($resultado);

        mysqli_stmt_close($stmt);

        if (!$venda) {
            throw new Exception("Pedido não encontrado.");
        }

        $id_cliente = (int)$venda['id_cliente'];
        $id_endereco_antigo = $venda['id_endereco_cliente'];

        /* ---------------------------------------------
           ATUALIZAR CLIENTE
        --------------------------------------------- */

        $stmt = mysqli_prepare(
            $conexao,
            "UPDATE clientes
             SET nome = ?, telefone = ?, tipo_entrega = ?
             WHERE id_cliente = ?"
        );

        mysqli_stmt_bind_param(
            $stmt,
            "sssi",
            $nome,
            $telefone,
            $tipo_entrega,
            $id_cliente
        );

        if (!mysqli_stmt_execute($stmt)) {
            throw new Exception("Erro ao atualizar os dados do cliente.");
        }

        mysqli_stmt_close($stmt);

        /* ---------------------------------------------
           ATUALIZAR OU CADASTRAR ENDEREÇO
        --------------------------------------------- */

        $id_endereco_cliente = null;

        if ($tipo_entrega === 'entregar') {

            if (!empty($id_endereco_antigo)) {

                $id_endereco_cliente = (int)$id_endereco_antigo;

                $stmt = mysqli_prepare(
                    $conexao,
                    "UPDATE enderecos_cliente
                     SET rua = ?, numero = ?, bairro = ?, obs_endereco = ?
                     WHERE id_endereco_cliente = ?
                       AND id_cliente = ?"
                );

                mysqli_stmt_bind_param(
                    $stmt,
                    "sissii",
                    $rua,
                    $numero,
                    $bairro,
                    $obs_entrega,
                    $id_endereco_cliente,
                    $id_cliente
                );

                if (!mysqli_stmt_execute($stmt)) {
                    throw new Exception("Erro ao atualizar o endereço.");
                }

                $afetadas = mysqli_stmt_affected_rows($stmt);
                mysqli_stmt_close($stmt);

                /*
                 * Se o endereço antigo não pertencer mais ao cliente
                 * ou não existir, será cadastrado outro.
                 */
                if ($afetadas === 0) {

                    $stmtBusca = mysqli_prepare(
                        $conexao,
                        "SELECT id_endereco_cliente
                         FROM enderecos_cliente
                         WHERE id_endereco_cliente = ?
                           AND id_cliente = ?
                         LIMIT 1"
                    );

                    mysqli_stmt_bind_param(
                        $stmtBusca,
                        "ii",
                        $id_endereco_cliente,
                        $id_cliente
                    );

                    mysqli_stmt_execute($stmtBusca);
                    $resultadoBusca = mysqli_stmt_get_result($stmtBusca);
                    $enderecoExiste = mysqli_fetch_assoc($resultadoBusca);
                    mysqli_stmt_close($stmtBusca);

                    if (!$enderecoExiste) {
                        $id_endereco_cliente = null;
                    }
                }
            }

            if (empty($id_endereco_cliente)) {

                $stmt = mysqli_prepare(
                    $conexao,
                    "INSERT INTO enderecos_cliente
                        (id_cliente, rua, numero, bairro, obs_endereco)
                     VALUES (?, ?, ?, ?, ?)"
                );

                mysqli_stmt_bind_param(
                    $stmt,
                    "isiss",
                    $id_cliente,
                    $rua,
                    $numero,
                    $bairro,
                    $obs_entrega
                );

                if (!mysqli_stmt_execute($stmt)) {
                    throw new Exception("Erro ao cadastrar o endereço.");
                }

                $id_endereco_cliente = mysqli_insert_id($conexao);
                mysqli_stmt_close($stmt);
            }
        }

        /* ---------------------------------------------
           VALIDAR PRODUTOS E CALCULAR TOTAL
        --------------------------------------------- */

        $itensValidados = [];
        $subtotalProdutos = 0;

        $stmtProduto = mysqli_prepare(
            $conexao,
            "SELECT id_produto, nome, valor
             FROM produtos
             WHERE id_produto = ?
             LIMIT 1"
        );

        foreach ($itens as $item) {

            $id_produto = filter_var(
                $item['id_produto'] ?? null,
                FILTER_VALIDATE_INT
            );

            $quantidade = filter_var(
                $item['qtd'] ?? null,
                FILTER_VALIDATE_INT
            );

            $obsProduto = trim((string)($item['obs_produto'] ?? ''));

            if (
                !$id_produto ||
                !$quantidade ||
                $quantidade < 1 ||
                $quantidade > 1000
            ) {
                throw new Exception("Produto ou quantidade inválidos.");
            }

            mysqli_stmt_bind_param(
                $stmtProduto,
                "i",
                $id_produto
            );

            if (!mysqli_stmt_execute($stmtProduto)) {
                throw new Exception("Erro ao consultar os produtos.");
            }

            $resultadoProduto = mysqli_stmt_get_result($stmtProduto);
            $produto = mysqli_fetch_assoc($resultadoProduto);

            if (!$produto) {
                throw new Exception(
                    "Um dos produtos selecionados não foi encontrado."
                );
            }

            $valorUnitario = (float)$produto['valor'];

            $subtotal = round(
                $valorUnitario * $quantidade,
                2
            );

            $subtotalProdutos += $subtotal;

            $itensValidados[] = [
                'id_produto' => (int)$produto['id_produto'],
                'quantidade' => $quantidade,
                'valor_unitario' => $valorUnitario,
                'subtotal' => $subtotal,
                'obs_produto' => substr($obsProduto, 0, 255)
            ];
        }

        mysqli_stmt_close($stmtProduto);

        /* ---------------------------------------------
           TAXA DE ENTREGA
        --------------------------------------------- */

        $taxaEntrega = ($tipo_entrega === 'entregar') ? 6.00 : 0.00;

        $total = round($subtotalProdutos + $taxaEntrega, 2);

        /* ---------------------------------------------
           ATUALIZAR VENDA EXISTENTE
        --------------------------------------------- */

        $stmt = mysqli_prepare(
            $conexao,
            "UPDATE vendas
             SET id_cliente = ?,
                 id_endereco_cliente = ?,
                 total = ?,
                 forma_pagamento = ?,
                 obs_pagamento = ?,
                 tipo_entrega = ?
             WHERE id_venda = ?"
        );

        mysqli_stmt_bind_param(
            $stmt,
            "iidsssi",
            $id_cliente,
            $id_endereco_cliente,
            $total,
            $forma_pagamento,
            $obs_pagamento,
            $tipo_entrega,
            $id_venda
        );

        if (!mysqli_stmt_execute($stmt)) {
            throw new Exception("Erro ao atualizar a venda.");
        }

        mysqli_stmt_close($stmt);

        /* ---------------------------------------------
           REMOVER ITENS ANTIGOS
        --------------------------------------------- */

        $stmt = mysqli_prepare(
            $conexao,
            "DELETE FROM itens_venda WHERE id_venda = ?"
        );

        mysqli_stmt_bind_param($stmt, "i", $id_venda);

        if (!mysqli_stmt_execute($stmt)) {
            throw new Exception("Erro ao remover os itens antigos.");
        }

        mysqli_stmt_close($stmt);

        /* ---------------------------------------------
           INSERIR ITENS ATUALIZADOS
        --------------------------------------------- */

        $stmtItem = mysqli_prepare(
            $conexao,
            "INSERT INTO itens_venda
                (
                    id_venda,
                    id_produto,
                    valor_unitario,
                    subtotal,
                    quantidade,
                    obs_produto
                )
             VALUES (?, ?, ?, ?, ?, ?)"
        );

        foreach ($itensValidados as $item) {

            $id_produto = $item['id_produto'];
            $quantidade = $item['quantidade'];
            $valorUnitario = $item['valor_unitario'];
            $subtotal = $item['subtotal'];
            $obsProduto = $item['obs_produto'];

            mysqli_stmt_bind_param(
                $stmtItem,
                "iiddis",
                $id_venda,
                $id_produto,
                $valorUnitario,
                $subtotal,
                $quantidade,
                $obsProduto
            );

            if (!mysqli_stmt_execute($stmtItem)) {
                throw new Exception("Erro ao salvar os produtos atualizados.");
            }
        }

        mysqli_stmt_close($stmtItem);

        mysqli_commit($conexao);

        header("Location: ver_pedidos.php?atualizado=1");
        exit;

    } catch (Throwable $erro) {

        mysqli_rollback($conexao);

        encerrarErro($erro->getMessage());
    }
}

/* =====================================================
   CARREGAR DADOS DO PEDIDO
===================================================== */

$sqlVenda = "
    SELECT
        v.id_venda,
        v.id_cliente,
        v.id_endereco_cliente,
        v.total,
        v.forma_pagamento,
        v.obs_pagamento,
        v.tipo_entrega,

        c.nome,
        c.telefone,

        e.rua,
        e.numero,
        e.bairro,
        e.obs_endereco

    FROM vendas v

    INNER JOIN clientes c
        ON c.id_cliente = v.id_cliente

    LEFT JOIN enderecos_cliente e
        ON e.id_endereco_cliente = v.id_endereco_cliente

    WHERE v.id_venda = ?
    LIMIT 1
";

$stmt = mysqli_prepare($conexao, $sqlVenda);
mysqli_stmt_bind_param($stmt, "i", $id_venda);
mysqli_stmt_execute($stmt);

$resultadoVenda = mysqli_stmt_get_result($stmt);
$pedido = mysqli_fetch_assoc($resultadoVenda);

mysqli_stmt_close($stmt);

if (!$pedido) {
    encerrarErro("Pedido não encontrado.");
}

/* =====================================================
   CARREGAR PRODUTOS
===================================================== */

$categorias = [
    'prato quente' => 'Pratos Quentes',
    'entrada' => 'Entradas',
    'poke' => 'Pokes',
    'temaki' => 'Temakis',
    'hot roll' => 'Hot Roll',
    'hossomaki' => 'Hossomaki',
    'uramaki' => 'Uramaki',
    'especial' => 'Especiais',
    'combinado' => 'Combinados',
    'sobremesa' => 'Sobremesas',
    'refrigerante' => 'Refrigerantes',
    'cerveja' => 'Cervejas',
    'agua' => 'Águas',
    'suco' => 'Sucos',
    'promocao' => 'Promoção'
];

$produtosPorCategoria = [];

foreach ($categorias as $categoria => $titulo) {
    $produtosPorCategoria[$categoria] = [];
}

$sqlProdutos = "
    SELECT id_produto, nome, valor, categoria
    FROM produtos
    WHERE ativo = 1
    ORDER BY nome ASC
";

$resultadoProdutos = mysqli_query($conexao, $sqlProdutos);

if (!$resultadoProdutos) {
    encerrarErro("Erro ao carregar os produtos.");
}

while ($produto = mysqli_fetch_assoc($resultadoProdutos)) {

    $categoria = $produto['categoria'];

    if (isset($produtosPorCategoria[$categoria])) {
        $produtosPorCategoria[$categoria][] = $produto;
    }
}

/* =====================================================
   CARREGAR ITENS DO PEDIDO
===================================================== */

$sqlItens = "
    SELECT
        iv.id_produto,
        p.nome,
        iv.quantidade,
        iv.valor_unitario,
        iv.obs_produto
    FROM itens_venda iv
    INNER JOIN produtos p
        ON p.id_produto = iv.id_produto
    WHERE iv.id_venda = ?
";

$stmtItens = mysqli_prepare($conexao, $sqlItens);
mysqli_stmt_bind_param($stmtItens, "i", $id_venda);
mysqli_stmt_execute($stmtItens);

$resultadoItens = mysqli_stmt_get_result($stmtItens);

$carrinhoInicial = [];

while ($item = mysqli_fetch_assoc($resultadoItens)) {

    $carrinhoInicial[] = [
        'id_produto' => (int)$item['id_produto'],
        'nome' => $item['nome'],
        'preco' => (float)$item['valor_unitario'],
        'qtd' => (int)$item['quantidade'],
        'obs_produto' => $item['obs_produto'] ?? ''
    ];
}

mysqli_stmt_close($stmtItens);

?>

<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Atualizar pedido #<?= (int)$id_venda ?></title>

    <link rel="stylesheet" href="style.css">
    <link rel="icon" type="image/png" href="icons/logo.png">
</head>

<body class="body">

<div style="display:flex;">

    <!-- MENU LATERAL -->

    <div style="display:flex;">

        <div id="menu">

            <div id="inicio" align="center">
                <button class="btn" onclick="window.location.href='inicio.php'">
                    <img class="icons_menu" src="icons/casa.png">
                    <div style="font-size:18px;">Início</div>
                </button>
            </div>

            <div id="novo_pedido" align="center">
                <button class="btn" onclick="window.location.href='novo_pedido.php'">
                    <img class="icons_menu" src="icons/carrinho_adicionar.png">
                    <div style="font-size:18px;">Novo Pedido</div>
                </button>
            </div>

            <div align="center">
                <button class="btn" onclick="window.location.href='ver_pedidos.php'">
                    <img class="icons_menu" src="icons/pedido.png">
                    <div style="font-size:18px;">Ver Pedidos</div>
                </button>
            </div>

            <div align="center">
                <button class="btn" onclick="window.location.href='produtos.php'">
                    <img class="icons_menu" src="icons/prato.png">
                    <div style="font-size:18px;">Pratos</div>
                </button>
            </div>

            <div align="center">
                <button class="btn" onclick="window.location.href=''">
                    <img class="icons_menu" src="icons/">
                    <div style="font-size:18px;">Cadastrar Fornecedor</div>
                </button>
            </div>

        </div>

        <div>
            <button id="btn_menu" onclick="alternarDiv()">
                <img id="ico_menu" src="icons/seta_direita.png">
            </button>
        </div>

    </div>

    <!-- FORMULÁRIO -->

    <form method="POST"
          action="atualizar_pedido.php"
          onsubmit="return prepararEnvio()"
          style="display:flex;width:90%;height:100vh;">

        <input type="hidden" name="id_venda" value="<?= (int)$id_venda ?>">
        <input type="hidden" name="itens" id="itens_hidden">
        <input type="hidden" name="carrinho_lista" id="carrinho_hidden">

        <!-- PRODUTOS -->

        <div class="div_nov_ped"
             align="center"
             style="overflow-y:auto;height:100vh;">

            <h2>Atualizar pedido #<?= (int)$id_venda ?></h2>

            <?php foreach ($categorias as $categoria => $titulo): ?>

                <div style="border:1px solid;margin-top:20px;">
                    <div style="border:7px solid;margin:8px;">

                        <div class="categoria">

                            <h1 style="color:red;">
                                <?= escapar($titulo) ?>:
                            </h1>

                            <div class="carrinho_container">

                                <?php if (!empty($produtosPorCategoria[$categoria])): ?>

                                    <?php foreach ($produtosPorCategoria[$categoria] as $produto): ?>

                                        <div class="produto">

                                            <strong><?= escapar($produto['nome']) ?></strong>

                                            <br>

                                            R$ <?= number_format((float)$produto['valor'], 2, ',', '.') ?>

                                            <br>

                                            <button
                                                type="button"
                                                class="btn_adicionar"
                                                onclick='abrir_popup_produto(
                                                    <?= (int)$produto["id_produto"] ?>,
                                                    <?= json_encode($produto["nome"], JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_TAG | JSON_HEX_AMP) ?>,
                                                    <?= json_encode((float)$produto["valor"]) ?>
                                                )'>
                                                Adicionar
                                            </button>

                                        </div>

                                    <?php endforeach; ?>

                                <?php else: ?>

                                    <div style="width:100%;padding:20px;">
                                        Nenhum produto cadastrado.
                                    </div>

                                <?php endif; ?>

                            </div>
                        </div>
                    </div>
                </div>

            <?php endforeach; ?>

        </div>

        <!-- CARRINHO -->

        <div class="div_nov_ped"
             align="center"
             style="overflow-y:auto;height:100vh;">

            <h2>Carrinho do pedido #<?= (int)$id_venda ?>:</h2>

            <div id="carrinho_lista"></div>

            <button type="button" onclick="limparCarrinho()">
                Limpar Carrinho
            </button>

        </div>

        <!-- DADOS DO CLIENTE -->

        <div class="div_nov_ped" id="comanda">

            <div id="div_dados" class="tabela">

                <table align="center">

                    <tr>
                        <td colspan="2" style="text-align:center;">
                            <h2>Dados do cliente:</h2>
                        </td>
                    </tr>

                    <tr>
                        <td class="td_pedido">Telefone:</td>
                        <td class="td_pedido">

                            <input
                                type="text"
                                name="telefone"
                                autocomplete="off"
                                id="telefone"
                                value="<?= escapar($pedido['telefone']) ?>"
                                style="font-size:20px;"
                                required>

                            <div id="lista_clientes"></div>

                        </td>
                    </tr>

                    <tr>
                        <td class="td_pedido">Nome:</td>
                        <td class="td_pedido">

                            <input
                                type="text"
                                name="nome"
                                id="nome"
                                value="<?= escapar($pedido['nome']) ?>"
                                style="font-size:20px;"
                                required>

                        </td>
                    </tr>

                </table>

            </div>

            <!-- ENTREGA -->

            <div id="div_entrega" class="tabela">

                <table align="center">

                    <tr>
                        <td colspan="2">
                            <h2>Envio do pedido:</h2>
                        </td>
                    </tr>

                    <tr>
                        <td colspan="2" class="td_pedido">

                            <select
                                class="select"
                                name="tipo_entrega"
                                id="tipo_entrega"
                                onchange="atualizar_entrega()">

                                <option value="retirada"
                                    <?= $pedido['tipo_entrega'] === 'retirada' ? 'selected' : '' ?>>
                                    Retirada
                                </option>

                                <option value="entregar"
                                    <?= $pedido['tipo_entrega'] === 'entregar' ? 'selected' : '' ?>>
                                    Entregar
                                </option>

                            </select>

                        </td>
                    </tr>

                </table>

                <table align="center"
                       id="endereco"
                       style="display:none;">

                    <tr>
                        <td class="td_pedido">Rua:</td>
                        <td class="td_pedido">

                            <input
                                type="text"
                                name="rua"
                                id="rua"
                                value="<?= escapar($pedido['rua'] ?? '') ?>"
                                style="font-size:20px;">

                        </td>
                    </tr>

                    <tr>
                        <td class="td_pedido">Número:</td>
                        <td class="td_pedido">

                            <input
                                type="number"
                                name="numero"
                                id="numero"
                                value="<?= escapar($pedido['numero'] ?? '') ?>"
                                style="font-size:20px;">

                        </td>
                    </tr>

                    <tr>
                        <td class="td_pedido">Bairro:</td>
                        <td class="td_pedido">

                            <input
                                type="text"
                                name="bairro"
                                id="bairro"
                                value="<?= escapar($pedido['bairro'] ?? '') ?>"
                                style="font-size:20px;">

                        </td>
                    </tr>

                    <tr>
                        <td class="td_pedido">Observação:</td>
                        <td class="td_pedido">

                            <input
                                type="text"
                                name="obs_entrega"
                                id="obs_entrega"
                                value="<?= escapar($pedido['obs_endereco'] ?? '') ?>"
                                style="font-size:20px;">

                        </td>
                    </tr>

                </table>

            </div>

            <!-- PAGAMENTO -->

            <div class="tabela">

                <div id="div_form_pag">

                    <table align="center">

                        <tr>
                                <input type="hidden" id="taxa_entrega_visivel" value="0,00" style="font-size:20px;" readonly>
                                <input type="hidden" name="taxa_entrega" id="taxa_entrega_hidden" value="0.00">
                        </tr>

                        <tr>
                            <td class="td_pedido">
                                Total: R$
                            </td>

                            <td class="td_pedido">

                                <input
                                    type="text"
                                    id="total_visivel"
                                    style="font-size:20px;"
                                    readonly>

                                <input
                                    type="hidden"
                                    name="total"
                                    id="total_hidden">

                            </td>
                        </tr>

                        <tr>
                            <td class="td_pedido">
                                Forma de pagamento:
                            </td>

                            <td class="td_pedido">

                                <select
                                    class="select"
                                    name="form_pag"
                                    id="form_pag"
                                    style="height:7vh;">

                                    <option value="dinheiro"
                                        <?= $pedido['forma_pagamento'] === 'dinheiro' ? 'selected' : '' ?>>
                                        Dinheiro
                                    </option>

                                    <option value="cartao"
                                        <?= $pedido['forma_pagamento'] === 'cartao' ? 'selected' : '' ?>>
                                        Cartão
                                    </option>

                                    <option value="pix"
                                        <?= $pedido['forma_pagamento'] === 'pix' ? 'selected' : '' ?>>
                                        Pix
                                    </option>

                                    <option value="ifood"
                                        <?= $pedido['forma_pagamento'] === 'ifood' ? 'selected' : '' ?>>
                                        iFood
                                    </option>

                                    <option value="fiado"
                                        <?= $pedido['forma_pagamento'] === 'fiado' ? 'selected' : '' ?>>
                                        Fiado
                                    </option>

                                </select>

                            </td>
                        </tr>

                        <tr>
                            <td class="td_pedido">
                                Observação:
                            </td>

                            <td class="td_pedido">

                                <input
                                    type="text"
                                    name="obs_pagamento"
                                    id="obs_pagamento"
                                    value="<?= escapar($pedido['obs_pagamento']) ?>"
                                    style="font-size:20px;">

                            </td>
                        </tr>

                        <tr>
                            <td colspan="2" style="text-align:center;">

                                <button
                                    type="submit"
                                    style="background-color:#990000ab;color:white;border:none;padding:10px 20px;cursor:pointer;">

                                    Salvar alterações

                                </button>

                                <button
                                    type="button"
                                    onclick="window.location.href='ver_pedidos.php'"
                                    style="padding:10px 20px;cursor:pointer;">

                                    Cancelar

                                </button>

                            </td>
                        </tr>

                    </table>

                </div>

            </div>

        </div>

    </form>

</div>

<!-- POPUP DO PRODUTO -->

<div id="produto" class="modal_fundo">

    <div class="modal">

        <button
            type="button"
            class="btn_fechar"
            onclick="fechar_popup_produto()">
            ×
        </button>

        <table border="1" align="center">

            <tr>
                <td>Nome:</td>
                <td id="nome_produto"></td>
            </tr>

            <tr>
                <td>Valor:</td>
                <td id="valor_produto"></td>
            </tr>

            <tr>
                <td>Quantidade:</td>
                <td>
                    <input
                        type="number"
                        id="quantidade"
                        value="1"
                        min="1">
                </td>
            </tr>

            <tr>
                <td>Obs:</td>
                <td>
                    <input
                        type="text"
                        id="obs_produto"
                        placeholder="Observação do produto">
                </td>
            </tr>

            <tr>
                <td colspan="2" style="text-align:center;">

                    <button
                        type="button"
                        class="btn_adicionar"
                        onclick="confirmarAdicao()">
                        Adicionar
                    </button>

                </td>
            </tr>

        </table>

    </div>

</div>

<script src="script.js"></script>

<script>
const TAXA_ENTREGA = 6.00;

let carrinho = <?= json_encode(
    $carrinhoInicial,
    JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_TAG | JSON_HEX_AMP
) ?>;

let produtoSelecionado = null;

/* =====================================================
   POPUP DE PRODUTO
===================================================== */

function abrir_popup_produto(id_produto, nome, valor) {

    produtoSelecionado = {
        id_produto: Number(id_produto),
        nome: nome,
        valor: Number(valor)
    };

    document.getElementById("produto").style.display = "flex";

    document.getElementById("nome_produto").textContent = nome;

    document.getElementById("valor_produto").textContent =
        Number(valor).toFixed(2).replace(".", ",");

    document.getElementById("quantidade").value = 1;
    document.getElementById("obs_produto").value = "";
}

function fechar_popup_produto() {
    document.getElementById("produto").style.display = "none";
    produtoSelecionado = null;
}

function confirmarAdicao() {

    if (!produtoSelecionado) {
        alert("Selecione um produto.");
        return;
    }

    const quantidade = parseInt(
        document.getElementById("quantidade").value
    );

    const observacao = document
        .getElementById("obs_produto")
        .value.trim();

    if (!Number.isInteger(quantidade) || quantidade < 1) {
        alert("Informe uma quantidade válida.");
        return;
    }

    adicionarAoCarrinho(
        produtoSelecionado.id_produto,
        produtoSelecionado.nome,
        produtoSelecionado.valor,
        quantidade,
        observacao
    );

    fechar_popup_produto();
}

/* =====================================================
   CARRINHO
===================================================== */

function adicionarAoCarrinho(
    id_produto,
    nome,
    preco,
    quantidade = 1,
    observacao = ""
) {

    const itemExistente = carrinho.find(item =>
        Number(item.id_produto) === Number(id_produto) &&
        item.obs_produto === observacao
    );

    if (itemExistente) {

        itemExistente.qtd += quantidade;

    } else {

        carrinho.push({
            id_produto: Number(id_produto),
            nome: nome,
            preco: Number(preco),
            qtd: quantidade,
            obs_produto: observacao
        });
    }

    atualizarCarrinho();
}

function removerItem(index) {
    carrinho.splice(index, 1);
    atualizarCarrinho();
}

function limparCarrinho() {

    if (!confirm("Deseja retirar todos os produtos do pedido?")) {
        return;
    }

    carrinho = [];
    atualizarCarrinho();
}

/* =====================================================
   ATUALIZAR CARRINHO
===================================================== */

function atualizarCarrinho() {

    const lista = document.getElementById("carrinho_lista");

    lista.innerHTML = "";

    let subtotalProdutos = 0;

    carrinho.forEach((item, index) => {

        const div = document.createElement("div");

        div.style.padding = "10px";
        div.style.margin = "10px";
        div.style.borderBottom = "1px solid #ccc";

        const subtotal = Number(item.preco) * Number(item.qtd);

        subtotalProdutos += subtotal;

        const texto = document.createElement("div");

        texto.textContent =
            `${item.nome} (x${item.qtd}) - R$ ${subtotal.toFixed(2).replace(".", ",")}`;

        div.appendChild(texto);

        if (item.obs_produto) {

            const obs = document.createElement("div");

            obs.textContent = "Obs: " + item.obs_produto;

            div.appendChild(obs);
        }

        const botao = document.createElement("button");

        botao.type = "button";
        botao.textContent = "❌";
        botao.style.height = "35px";
        botao.style.width = "35px";

        botao.addEventListener("click", function() {
            removerItem(index);
        });

        div.appendChild(botao);

        lista.appendChild(div);
    });

    const tipoEntrega = document.getElementById("tipo_entrega").value;

    const taxaEntrega = tipoEntrega === "entregar"
        ? TAXA_ENTREGA
        : 0;

    const total = subtotalProdutos + taxaEntrega;

    document.getElementById("taxa_entrega_visivel").value =
        taxaEntrega.toFixed(2).replace(".", ",");

    document.getElementById("taxa_entrega_hidden").value =
        taxaEntrega.toFixed(2);

    document.getElementById("total_visivel").value =
        total.toFixed(2).replace(".", ",");

    document.getElementById("total_hidden").value =
        total.toFixed(2);
}

/* =====================================================
   PREPARAR ENVIO
===================================================== */

function prepararEnvio() {

    if (carrinho.length === 0) {
        alert("Adicione pelo menos um produto ao pedido.");
        return false;
    }

    const tipoEntrega = document.getElementById("tipo_entrega").value;

    if (tipoEntrega === "entregar") {

        const rua = document.getElementById("rua").value.trim();
        const numero = document.getElementById("numero").value.trim();
        const bairro = document.getElementById("bairro").value.trim();

        if (!rua || !numero || !bairro) {
            alert("Preencha rua, número e bairro para a entrega.");
            return false;
        }
    }

    atualizarCarrinho();

    const itens = carrinho.map(item => ({
        id_produto: Number(item.id_produto),
        qtd: Number(item.qtd),
        obs_produto: item.obs_produto || ""
    }));

    const listaTexto = carrinho.map(item => {

        let texto =
            `${item.nome} (x${item.qtd}) - R$ ${(item.preco * item.qtd).toFixed(2)}`;

        if (item.obs_produto) {
            texto += " | Obs: " + item.obs_produto;
        }

        return texto;

    }).join("\n");

    document.getElementById("itens_hidden").value =
        JSON.stringify(itens);

    document.getElementById("carrinho_hidden").value =
        listaTexto;

    return true;
}

/* =====================================================
   BUSCAR CLIENTES PELO TELEFONE
===================================================== */

const campoTelefoneCliente = document.getElementById("telefone");
const listaClientesBusca = document.getElementById("lista_clientes");

campoTelefoneCliente.addEventListener("input", function() {

    const valorTelefone = campoTelefoneCliente.value.trim();

    listaClientesBusca.innerHTML = "";

    if (valorTelefone.length < 3) {
        return;
    }

    fetch("buscar_clientes.php?telefone=" + encodeURIComponent(valorTelefone))

        .then(response => {
            if (!response.ok) {
                throw new Error("Erro na consulta.");
            }

            return response.json();
        })

        .then(clientes => {

            listaClientesBusca.innerHTML = "";

            if (!Array.isArray(clientes)) {
                return;
            }

            clientes.forEach(cliente => {

                const opcao = document.createElement("div");

                opcao.className = "opcao_cliente";

                const nome = document.createElement("strong");
                nome.textContent = cliente.nome || "";

                const telefone = document.createElement("span");
                telefone.textContent = cliente.telefone || "";

                opcao.appendChild(nome);
                opcao.appendChild(document.createElement("br"));
                opcao.appendChild(telefone);

                opcao.addEventListener("click", function() {

                    campoTelefoneCliente.value = cliente.telefone || "";

                    document.getElementById("nome").value =
                        cliente.nome || "";

                    document.getElementById("rua").value =
                        cliente.rua || "";

                    document.getElementById("numero").value =
                        cliente.numero || "";

                    document.getElementById("bairro").value =
                        cliente.bairro || "";

                    listaClientesBusca.innerHTML = "";
                });

                listaClientesBusca.appendChild(opcao);
            });
        })

        .catch(erro => {
            console.error("Erro ao buscar clientes:", erro);
        });
});

/* =====================================================
   ATUALIZAR ENTREGA
===================================================== */

function atualizar_entrega() {

    const tipoEntrega = document.getElementById("tipo_entrega").value;

    const endereco = document.getElementById("endereco");

    const rua = document.getElementById("rua");
    const numero = document.getElementById("numero");
    const bairro = document.getElementById("bairro");

    if (tipoEntrega === "entregar") {

        endereco.style.display = "table";

        rua.required = true;
        numero.required = true;
        bairro.required = true;

    } else {

        endereco.style.display = "none";

        rua.required = false;
        numero.required = false;
        bairro.required = false;
    }

    atualizarCarrinho();
}

/* =====================================================
   INICIALIZAR
===================================================== */

document.addEventListener("DOMContentLoaded", function() {

    atualizar_entrega();
    atualizarCarrinho();

});
</script>

</body>
</html>

<?php
mysqli_close($conexao);
?>
