<?php

$id =$_GET['id'];
// echo $id;
session_start();
if (isset($_SESSION['user'])) {
    header("location:fun/add_pro_cart.php?id=$id");
}else{
    header("location:login.php?id=$id");
}

?>