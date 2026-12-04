
<?php

include 'conexao.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['id_cancelar'])) {

    $id_produto = intval($_POST['id_cancelar']);

    $sql = "UPDATE produtos SET ativo = 0 WHERE id_produto = ?";

    $stmt = mysqli_prepare($conexao, $sql);

    if (!$stmt) {
        die("Erro ao preparar consulta: " . mysqli_error($conexao));
    }

    mysqli_stmt_bind_param($stmt, "i", $id_produto);

    if (mysqli_stmt_execute($stmt)) {

        mysqli_stmt_close($stmt);

        header("Location: produtos.php?mensagem=Produto desativado com sucesso");
        exit;

    } else {

        echo "Erro ao desativar produto: " . mysqli_stmt_error($stmt);

    }

    mysqli_stmt_close($stmt);

} else {

    header("Location: produtos.php");
    exit;

}

?>
