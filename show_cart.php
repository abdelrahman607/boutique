<?php
include("fun/connect.php");
include("includes/head.php");
include("includes/header.php");
?>
<table class="table m-3">
                  <thead class="bg-light">
                    <tr>
                      <th class="border-0" scope="col"> <strong class="text-small text-uppercase">id</strong></th>
                      <th class="border-0" scope="col"> <strong class="text-small text-uppercase">id_user</strong></th>
                      <th class="border-0" scope="col"> <strong class="text-small text-uppercase">id_pro</strong></th>
                      <th class="border-0" scope="col"> <strong class="text-small text-uppercase">count</strong></th>
                      <th class="border-0" scope="col"> </th>
                    </tr>
                  </thead>
                  <tbody>
                    <?php
      
$select_pro = "SELECT * FROM task_cart  ";
$result_pro = $con -> query($select_pro);
while ($row_pro = $result_pro -> fetch_assoc()) {
?>
     <tr>
                      <td class="align-middle border-0" scope="row">
                        <p class="mb-0 small"><?=$row_pro['id']?></p>
                        </div>
                      </td>
                      <td class="align-middle border-0">
                        <p class="mb-0 small"><?=$row_pro['id_user']?></p>
                      </td>
                      
                      <td class="align-middle border-0">
                        <p class="mb-0 small"><?=$row_pro['id_pro']?></p>
                      </td>
                      <td class="align-middle border-0">
                        <p class="mb-0 small"><?=$row_pro['count']?></p>
                       
                      </td>
                    </tr>
<?php
}
?>
</tbody> 
</table>
