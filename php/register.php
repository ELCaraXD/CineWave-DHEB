<?php
include "bibliotecas/cons.php";
require_once "bibliotecas/DLL.php";

//pegando as informaçoes do registrar
extract($_POST);

//vejo se a sessao ta aberta, se nao eu abro
if(!isset($_SESSION))SESSION_START();

//vendo se eu cliquei o botao de registrar
if(isset($b1)) {

      $consulta = "INSERT INTO usuario (nome, senha) values ('$login','$senha')";
      $resultado = banco($server, $user, $password, $db, $consulta);
      
      $_SESSION['Logado'] = 'ok';
		  $_SESSION['Nome'] = $login;
      header('Location: ../index.php');
    
}

?>
