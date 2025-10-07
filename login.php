<?php

// session_start();
include("includes/head.php");
include("includes/header.php");
if (isset($_GET['id'])) {
$id = $_GET['id'];
}
if (!isset($_SESSION['user'])) {
    


?>
<center>
<h4 class="mt-5">YOU SHOULD HAVE ACCOUNT TO ADD TO CART</h4>
</center>
<form class="m-5 w-60 user  align-items-center " action="fun/add_client.php?id=<?=$id?>" method="POST">
                                <div class="form-group row">
                                    <div class="col-sm-12 mb-3 mb-sm-0">
                                        <input type="text" class="form-control form-control-user" id="exampleFirstName"
                                            placeholder="First Name" name="name">
                                    </div>
                                    
                                </div>
                                <div class="form-group">
                                    <input type="email" class="form-control form-control-user" id="exampleInputEmail"
                                        placeholder="Email Address" name="email">
                                </div>
                                    
                                    <div class="form-group">
                                        <input type="text" class="form-control form-control-user mt-3" id="exampleLastName"
                                            placeholder="location" name="location">
                                    </div>
                                    
                                
                                        <input type="submit" class="btn btn-primary form-control" id="exampleLastName"
                                            value="login" >    
                                            
                                            <hr>

                               
                            </form>
                            <?php
}else{
?>
<center>
    <?php
    echo '<h4 class="mt-5">YOU ALEADY HAVE ACCOUNT</h4>';
    
    ?>
</center>
<?php
}