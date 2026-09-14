<?php
include "bibliotecas/cons.php";
require_once "bibliotecas/DLL.php";

//extract que pega as informaçoes do table do login
extract($_POST);

//vejo se a sessao ta aberta, se nao eu abro
//era pra ta usando isso em todos em vez de so iniciar
//mas ta dando certo ent dps muda
if(!isset($_SESSION))SESSION_START();


//pergunto se o botao de logar foi apertado
//quando eu uso o extract oque tem "name=nome do negocio" vira variavel aqui no php

extract($_POST);


if(isset($b2)){
    $consulta = "SELECT * FROM usuario WHERE nome = '$login' and senha = '$senha' ";
    $resultado = banco($server, $user, $password, $db, $consulta);
    $linha = $resultado->fetch_assoc();

	$senha_Salva = $linha['senha']; 
	$nome_Salva = $linha['senha'];

	if ($senha_Salva == $senha && $senha_Salva == $senha){
		header('Location: ../index.php');
		$_SESSION['Logado'] = 'ok';
		$_SESSION['Nome'] = '$login';
	}else{
		header('Location: ../html/login.html');
	}
}

?>
