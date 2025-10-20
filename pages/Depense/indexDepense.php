<?php 
    require("../../inc/functions.php");
    $res1 = Depense_par_rubrique();
    $res2 = Depense_par_admin();
    
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recettes - Budget de l'État</title>
    <link href="../../bootstrap/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4 shadow">
  <div class="container">
    <a class="navbar-brand fw-bold" href="#">Budget 2025</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="#">Ventilation des dépenses par rubrique</a></li>
        <li class="nav-item"><a class="nav-link" href="#">Selon leur rattachement administratif</a></li>
       
      </ul>
    </div>
  </div>
</nav>

<div class="container">

  <!-- Tableau 1 -->
  <h3 class="fw-bold text-primary">Répartition des dépenses par nature économique</h3>
  <table class="table table-bordered table-striped table-hover">
    <thead class="table-dark">
      <tr>
        <th>RUBRIQUES</th>
        <th>Montant 2024</th>
        <th>Montant 2025</th>
      </tr>
    </thead>
    <tbody>
      <?php 
        $total1_2024 = 0;
        $total1_2025 = 0;
        while ($r = mysqli_fetch_assoc($res1)){ 
            $total1_2024 += $r["montant_2024"];
            $total1_2025 += $r["montant_2025"];
      ?>
        <tr>
          <td><?= $r["rubrique"] ?></td>
          <td><?= number_format($r["montant_2024"], 0, ',', ' ') ?></td>
          <td><?= number_format($r["montant_2025"], 0, ',', ' ') ?></td>
        </tr>
      <?php } ?>
    </tbody>
    <tfoot class="table-secondary fw-bold">
      <tr>
        <td>Total</td>
        <td><?= number_format($total1_2024, 0, ',', ' ') ?></td>
        <td><?= number_format($total1_2025, 0, ',', ' ') ?></td>
      </tr>
    </tfoot>
  </table>

  <!-- Tableau 2 -->
  <h3 class="fw-bold text-primary mt-5">Répartition des dépenses selon leur rattachement administratif</h3>
  <table class="table table-bordered table-striped table-hover">
    <thead class="table-dark">
      <tr>
        <th>INSTITUTIONS / MINISTÈRES</th>
        <th>Montant 2024</th>
        <th>Montant 2025</th>
      </tr>
    </thead>
    <tbody>
      <?php 
        $total2_2024 = 0;
        $total2_2025 = 0;
        while ($r = mysqli_fetch_assoc($res2)){ 
            $total2_2024 += $r["montant_2024"];
            $total2_2025 += $r["montant_2025"];
      ?>
        <tr>
          <td><?= $r["institution"] ?></td>
          <td><?= number_format($r["montant_2024"], 0, ',', ' ') ?></td>
          <td><?= number_format($r["montant_2025"], 0, ',', ' ') ?></td>
        </tr>
      <?php } ?>
    </tbody>
    <tfoot class="table-secondary fw-bold">
      <tr>
        <td>Total</td>
        <td><?= number_format($total2_2024, 0, ',', ' ') ?></td>
        <td><?= number_format($total2_2025, 0, ',', ' ') ?></td>
      </tr>
    </tfoot>
  </table>


</div>

<script src="../../bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>
