<?php
include("fun/connect.php");
session_start();
$id = $_GET['id'];
$username =$_SESSION['user'];
$select = "SELECT * FROM clients WHERE name = '$username'";
$result = $con -> query($select);
$row = $result -> fetch_assoc();
$id_user =  $row['id'];
$_SESSION['id_user'] = $id_user;
$quant = 1;

$select_pro = "SELECT * FROM task_cart WHERE id_user = '$id_user' && id_pro = '$id' ";
$result_pro = $con -> query($select_pro);
$row_pro = $result_pro -> fetch_assoc();
$num = $result_pro -> num_rows;


// while ($row_pro = $result_pro -> fetch_assoc()) {

$quant =1;

// if( $_GET['id'] !=  $row_pro['id_pro'] ) {
if($num > 0){

    $count = $row_pro['count'];

    $count++;

$update = "UPDATE task_cart SET count = '$count' WHERE id_pro = '$id' ";


$con ->query($update);

}else{
$insert = "INSERT INTO task_cart( id_user, id_pro, count) VALUES ('$id_user','$id','$quant')";
$con ->query($insert);
}

// }
header("location:show_cart.php?off=1");
?>
 
