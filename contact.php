<?php
include("includes/head.php");
include("includes/header.php");
?>
 <section class="py-5 m-4">
         <!-- BILLING ADDRESS-->
          <h2 class="h5 text-uppercase mb-4">Contact Us</h2>
          <div class="row ">
            <div class="col-lg-9">
              <?php
             
              ?>
              <form >
                <div class="row">
                  <div class="col-lg-6 form-group">
                    <label class="text-small text-uppercase" for="firstName">First name</label>
                    <input class="form-control form-control-lg" id="firstName" type="text" placeholder="Enter your first name">
                  </div>
                  <div class="col-lg-6 form-group">
                    <label class="text-small text-uppercase" for="lastName">Last name</label>
                    <input class="form-control form-control-lg" id="lastName" type="text" placeholder="Enter your last name">
                  </div>
                  <div class="col-lg-6 form-group">
                    <label class="text-small text-uppercase" for="email">Email address</label>
                    <input class="form-control form-control-lg" id="email" type="email" placeholder="e.g. Jason@example.com">
                  </div>
                  <div class="col-lg-6 form-group">
                    <label class="text-small text-uppercase" for="phone">Phone number</label>
                    <input class="form-control form-control-lg" id="phone" type="tel" placeholder="e.g. +02 245354745">
                  </div>
                       <div class="col-lg-6 form-group">
                        <label class="text-small text-uppercase" for="state4">massage</label>
                        <input class="form-control form-control-lg" id="state4" type="text">
                      </div>
                    </div>
                  </div>
                  <?php
                  if (isset($_GET['error'])) {
                    ?>
                    <!-- <div class="alert alert-success d-none"><?=$_GET?></div> -->
                    <?php
                  }
?>
                  <div class="col-lg-12 form-group">
                    <button class="btn btn-dark" id="submit" type="submit">send your massage</button>
                  </div>
                </div>
              </form>
            </div>            
          </div>
        </section>
        <div class="alert alert-success d-none"></div>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
        <!-- <script src="js/ajax.js"></script> -->
        <script src="js/train.js"></script>