<?php
include("includes/head.php");
include("includes/header.php");
?>
<form action="fun/do_add_pro.php" method="POST" enctype="multipart/form-data">
                <div class="row m-3">
                  
                  <div class="col-lg-12">
                    <div class="row  " id="alternateAddress">
                      <div class="col-12 mt-4">
                        <h2 class="h4 text-uppercase mb-4">Alternative billing details</h2>
                      </div>
                      <div class="col-lg-6 form-group">
                        <label class="text-small text-uppercase" for="firstName2">product name</label>
                        <input class="form-control form-control-lg" id="firstName2" type="text" placeholder="Enter your product name" name="name">
                      </div>
                      <div class="col-lg-6 form-group">
                        <label class="text-small text-uppercase" for="lastName2">price</label>
                        <input class="form-control form-control-lg" id="lastName2" type="text" placeholder="Enter your  price product" name="price">
                      </div>
                     
                      
                      <div class="col-lg-6 form-group">
                        <label class="text-small text-uppercase" for="company2">choose image</label>
                        <input class="form-control form-control-lg" id="company2" type="file" multiple placeholder="Your company name" multipart name="image[]">
                      </div>
                      <div class="col-lg-6 form-group">
                        <label class="text-small text-uppercase" for="desr">desription</label>
                        <input class="form-control form-control-lg" id="desr" type="text" placeholder="House number and street name" name="desr">
                      </div>
                      <div class="col-lg-12 form-group">
                        <label class="text-small text-uppercase" for="sku">SKU</label>
                        <input class="form-control form-control-lg" id="sku" type="number" placeholder="House number and street name" name="sku">
                      </div>
                      <div class="col-lg-12 form-group">
                        <label class="text-small text-uppercase" for="tags">Tags</label>
                        <input class="form-control form-control-lg" id="tags" type="text" name="tags" placeholder="Apartment, Suite, Unit, etc (optional)">
                      </div>
                      <div class="col-lg-6 form-group">
                        <label class="text-small text-uppercase" for="cat">category</label>
                        <input class="form-control form-control-lg" id="cat" type="text" name="cat" placeholder="enter the category of product">
                      </div>
                      
                    </div>
                  </div>
                  <div class="col-lg-12 form-group">
                    <button class="btn btn-dark" type="submit">Place order</button>
                  </div>
                </div>
              </form>