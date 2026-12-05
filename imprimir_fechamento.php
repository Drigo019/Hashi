
<?php
require 'conexao.php';

// =====================================================
// PERÍODO
// =====================================================

$periodo = $_GET['periodo'] ?? 'hoje';

switch ($periodo) {

    case 'ontem':
        $condicao_data = "DATE(data) = CURDATE() - INTERVAL 1 DAY";
        $titulo_periodo = "Ontem";
        break;

    case 'semana':
        $condicao_data = "YEARWEEK(data, 1) = YEARWEEK(CURDATE(), 1)";
        $titulo_periodo = "Esta semana";
        break;

    case 'mes':
        $condicao_data = "YEAR(data) = YEAR(CURDATE()) AND MONTH(data) = MONTH(CURDATE())";
        $titulo_periodo = "Este mês";
        break;

    default:
        $periodo = 'hoje';
        $condicao_data = "DATE(data) = CURDATE()";
        $titulo_periodo = "Hoje";
        break;
}


// =====================================================
// TOTAL DO FECHAMENTO
// =====================================================

$sql_total = "
    SELECT COALESCE(SUM(total), 0) AS total_periodo
    FROM vendas
    WHERE $condicao_data
";

$resultado_total = mysqli_query($conexao, $sql_total);

if (!$resultado_total) {
    die("Erro ao calcular total: " . mysqli_error($conexao));
}

$dados_total = mysqli_fetch_assoc($resultado_total);

$total_periodo = (float) $dados_total['total_periodo'];


// =====================================================
// TOTAL POR FORMA DE PAGAMENTO
// =====================================================

$sql_pagamentos = "
    SELECT forma_pagamento, SUM(total) AS total
    FROM vendas
    WHERE $condicao_data
    AND status = 'entregue'
    GROUP BY forma_pagamento
";

$resultado_pagamentos = mysqli_query($conexao, $sql_pagamentos);

if (!$resultado_pagamentos) {
    die("Erro ao calcular pagamentos: " . mysqli_error($conexao));
}

$pagamentos = [
    'dinheiro' => 0,
    'cartão' => 0,
    'pix' => 0,
    'ifood' => 0,
    'fiado' => 0
];

while ($linha = mysqli_fetch_assoc($resultado_pagamentos)) {

    $forma = mb_strtolower(trim($linha['forma_pagamento'] ?? ''), 'UTF-8');

    $forma = str_replace(['á', 'ã'], ['a', 'a'], $forma);

    if ($forma == 'cartao') {
        $forma = 'cartão';
    }

    if (isset($pagamentos[$forma])) {
        $pagamentos[$forma] += (float) $linha['total'];
    }
}


// =====================================================
// QUANTIDADE DE PEDIDOS DE ENTREGA E RETIRADA
// =====================================================

$sql_quantidade = "
    SELECT

        SUM(
            CASE
                WHEN LOWER(TRIM(tipo_entrega)) IN ('entregar', 'entrega')
                THEN 1
                ELSE 0
            END
        ) AS quantidade_entrega,

        SUM(
            CASE
                WHEN LOWER(TRIM(tipo_entrega)) = 'retirada'
                THEN 1
                ELSE 0
            END
        ) AS quantidade_retirada

    FROM vendas

    WHERE $condicao_data
    AND status = 'entregue'
";

$resultado_quantidade = mysqli_query($conexao, $sql_quantidade);

if (!$resultado_quantidade) {
    die("Erro ao contar pedidos: " . mysqli_error($conexao));
}

$dados_quantidade = mysqli_fetch_assoc($resultado_quantidade);

$quantidade_entrega = (int) ($dados_quantidade['quantidade_entrega'] ?? 0);
$quantidade_retirada = (int) ($dados_quantidade['quantidade_retirada'] ?? 0);

?>

<!DOCTYPE html>
<html lang="pt-BR">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Imprimir Fechamento</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 30px;
            font-family: Arial, Helvetica, sans-serif;
            background: white;
        }

        .container {
            width: 100%;
            max-width: 500px;
            margin: 0 auto;
        }

        h2 {
            text-align: center;
            margin-bottom: 5px;
        }

        .periodo {
            text-align: center;
            margin-bottom: 20px;
        }

        #tabela_fechamento {
            width: 100%;
            border-collapse: collapse;
        }

        #tabela_fechamento th,
        #tabela_fechamento td {
            border: 1px solid black;
            padding: 12px;
            text-align: center;
        }

        #tabela_fechamento th {
            background: #eeeeee;
        }

        .total {
            font-weight: bold;
        }

        .botoes {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 20px;
        }

        button {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 15px;
        }

        .btn_imprimir {
            background: #222;
            color: white;
        }

        .btn_voltar {
            background: #ddd;
            color: black;
        }

        @media print {

            @page {
                size: A4 portrait;
                margin: 10mm;
            }

            html, body {
                margin: 0 !important;
                padding: 0 !important;
                width: 100% !important;
                height: auto !important;
                background: white !important;
            }

            .container {
                width: 100% !important;
                max-width: none !important;
                margin: 0 !important;
            }

            .botoes {
                display: none !important;
            }

            #tabela_fechamento {
                page-break-inside: avoid;
                break-inside: avoid;
            }

            #tabela_fechamento tr {
                page-break-inside: avoid;
                break-inside: avoid;
            }

            #tabela_fechamento th,
            #tabela_fechamento td {
                background: white !important;
            }
        }

    </style>

</head>

<body>

    <div class="container">

        <h2>Fechamento do Caixa</h2>

        <div class="periodo">
            Período: <?= htmlspecialchars($titulo_periodo); ?>
        </div>

        <table id="tabela_fechamento">

            <tr>
                <th>Dinheiro:</th>
                <th>Cartão:</th>
            </tr>

            <tr>
                <td>
                    R$ <?= number_format($pagamentos['dinheiro'], 2, ',', '.'); ?>
                </td>

                <td>
                    R$ <?= number_format($pagamentos['cartão'], 2, ',', '.'); ?>
                </td>
            </tr>

            <tr>
                <th>Pix:</th>
                <th>iFood:</th>
            </tr>

            <tr>
                <td>
                    R$ <?= number_format($pagamentos['pix'], 2, ',', '.'); ?>
                </td>

                <td>
                    R$ <?= number_format($pagamentos['ifood'], 2, ',', '.'); ?>
                </td>
            </tr>

            <tr>
                <th>Fiado:</th>
                <th>Total:</th>
            </tr>

            <tr>
                <td>
                    R$ <?= number_format($pagamentos['fiado'], 2, ',', '.'); ?>
                </td>

                <td class="total">
                    R$ <?= number_format($total_periodo, 2, ',', '.'); ?>
                </td>
            </tr>

            <!-- QUANTIDADE DE PEDIDOS -->

            <tr>
                <th>Pedidos de entrega:</th>
                <th>Pedidos de retirada:</th>
            </tr>

            <tr>
                <td class="total">
                    <?= $quantidade_entrega; ?>
                </td>

                <td class="total">
                    <?= $quantidade_retirada; ?>
                </td>
            </tr>

            <tr>
                <th colspan="2">
                    Total de pedidos entregues:
                    <?= $quantidade_entrega + $quantidade_retirada; ?>
                </th>
            </tr>

        </table>

        <div class="botoes">

            <button class="btn_imprimir" onclick="window.print()">
                Imprimir
            </button>

            <button class="btn_voltar" onclick="history.back()">
                Voltar
            </button>

        </div>

    </div>

</body>
</html>
