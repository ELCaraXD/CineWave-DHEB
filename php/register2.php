<?php

include "bibliotecas/cons.php";
require_once "bibliotecas/DLL.php";
//vejo se a sessao ta aberta, se nao eu abro
if(!isset($_SESSION))SESSION_START();
extract($_POST);

//vejo se a pessoa clico em comprar
if(isset($b1)) {
	//crio o lugar onde quero salvar a nota da compra
	//esse date(aidadao) serve pra pegar a data e hora
	$numero = rand(1, 100000);

    date_default_timezone_set('America/Sao_Paulo');
	$data = date("Y-m-d H:i:s");

	$valor = $_SESSION['val_car'];
	$filmes = 'N.D.A';
	$pag = 'PIX';

	$usu = $_SESSION['Nome'];

	// Busco o ID do usuário
    $consulta = "SELECT id FROM usuario WHERE nome = '$usu'";
    $resultado_id = banco($server, $user, $password, $db, $consulta);

    // Extraio o ID do resultado
    $linha = mysqli_fetch_assoc($resultado_id);
    $id = $linha['id'];


	//fazendo compra
	$consulta = "INSERT INTO compra (n_venda, nome_usuario, valor, datahora, filmes, forma_pagamento, fk_usuario_id,CPF,endereco) values ('$numero','$Nome','$valor','$data','$filmes','$pag','$id','$CPF','$End')";
	$resultado = banco($server, $user, $password, $db, $consulta);

	$_SESSION['cmh10'] = '';
    $_SESSION['Hate'] = '';
    $_SESSION['Odise'] = '';
    
    $_SESSION['Ace'] = '';
    $_SESSION['Anna'] = '';
    $_SESSION['Diar'] = '';
    
    $_SESSION['Derv'] = '';
    $_SESSION['Drama'] = '';
    $_SESSION['Extra'] = '';
    
    $_SESSION['Gent'] = '';
    $_SESSION['Gent2'] = '';
    $_SESSION['Inter'] = '';
    
    $_SESSION['Missa'] = '';
    $_SESSION['Tele'] = '';
    $_SESSION['Missa2'] = '';
    
    $_SESSION['Rambo'] = '';

		$destinatario = $email;
		$assunto = 'Compra no site Cine Wave DHEB';
		$mensagem = "Sua compra no site Cine Wave DHEB foi uma sucesso, as informaçoes: numero da compra: $numero , nome: $Nome, valor: $valor$, data da compra: $data, filmes: $filmes, forma de pagamento: $pag, CPF do comprador: $CPF, endereço da compra: $End ";
		$cabecalhos = "From: '$email' \r\n";
		$cabecalhos .= "Reply-To: 202413600011@ifba.edu.br\r\n";
		$cabecalhos .= "Content-Type: text/plain; charset=UTF-8\r\n";
		if (mail($destinatario, $assunto,
		$mensagem, $cabecalhos)) {
		} else {
		}

           header('Location: ../index.php');
          exit;
	}

?>