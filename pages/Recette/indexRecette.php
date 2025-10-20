<?php 
    require("../../inc/functions.php");
    $res1 = Recettes_fisc_int();
    $res2 = Recettes_dou();
    $res3 = Recettes_non_fisc();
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
        <li class="nav-item"><a class="nav-link active" href="#">Recettes fiscales intérieures</a></li>
        <li class="nav-item"><a class="nav-link" href="#">Recettes douanières</a></li>
        <li class="nav-item"><a class="nav-link" href="#">Recettes non fiscales</a></li>
        <li class="nav-item"><a class="nav-link" href="#">Dons</a></li>
      </ul>
    </div>
  </div>
</nav>

<div class="container">

  <!-- Tableau 1 -->
  <h3 class="fw-bold text-primary">Recettes fiscales intérieures (en milliards d'Ariary)</h3>
  <table class="table table-bordered table-striped table-hover">
    <thead class="table-dark">
      <tr>
        <th>Nature d'impôt</th>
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
          <td><?= $r["nature_impot"] ?></td>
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
  <h3 class="fw-bold text-primary mt-5">Recettes douanières (en milliards d'Ariary)</h3>
  <table class="table table-bordered table-striped table-hover">
    <thead class="table-dark">
      <tr>
        <th>Nature de droits / taxes</th>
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
          <td><?= $r["type_droit_ou_taxe"] ?></td>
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

  <!-- Tableau 3 -->
  <h3 class="fw-bold text-primary mt-5">Recettes non fiscales (en milliards d'Ariary)</h3>
  <table class="table table-bordered table-striped table-hover mb-5">
    <thead class="table-dark">
      <tr>
        <th>Catégorie</th>
        <th>Montant 2024</th>
        <th>Montant 2025</th>
      </tr>
    </thead>
    <tbody>
      <?php 
        $total3_2024 = 0;
        $total3_2025 = 0;
        while ($r = mysqli_fetch_assoc($res3)){ 
            $total3_2024 += $r["montant_2024"];
            $total3_2025 += $r["montant_2025"];
      ?>
        <tr>
          <td><?= $r["categorie"] ?></td>
          <td><?= number_format($r["montant_2024"], 0, ',', ' ') ?></td>
          <td><?= number_format($r["montant_2025"], 0, ',', ' ') ?></td>
        </tr>
      <?php } ?>
    </tbody>
    <tfoot class="table-secondary fw-bold">
      <tr>
        <td>Total</td>
        <td><?= number_format($total3_2024, 0, ',', ' ') ?></td>
        <td><?= number_format($total3_2025, 0, ',', ' ') ?></td>
      </tr>
    </tfoot>
  </table>

</div>

<script src="../../bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>
