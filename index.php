<?php 
require("inc/functions.php");
error_reporting(E_ALL);
ini_set('display_errors',1);
ini_set('display_startup_errors',1);
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Loi de Finance - Tableau de Bord</title>
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="bg-light">

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow">
  <div class="container">
    <a class="navbar-brand fw-bold" href="#">Loi de Finance 2025</a>
    <div>
      <a href="pages/Recette/indexRecette.php" class="btn btn-light btn-sm me-2">Recettes</a>
      <a href="pages/Depense/indexDepense.php" class="btn btn-light btn-sm me-2">Dépenses</a>
      <a href="pages/Deficit/index.php" class="btn btn-light btn-sm">Déficit</a>
    </div>
  </div>
</nav>

<div class="container mt-5">
    <h2 class="text-center fw-bold text-primary mb-4">Tableau de Bord Général</h2>

    <div class="row g-4 text-center">

        <!-- Total Recettes -->
        <div class="col-md-4">
            <div class="card border-primary shadow-sm">
                <div class="card-body">
                    <h5 class="card-title text-primary fw-bold">Total Recettes 2025</h5>
                    <p class="display-6">
                        <?= number_format(total_recette_2025(), 0, ',', ' ') ?> Ar
                    </p>
                    <a href="pages/Recette/indexRecette.php" class="btn btn-primary mt-2">Voir détails</a>

                </div>
            </div>
        </div>

        <!-- Total Dépenses -->
        <div class="col-md-4">
            <div class="card border-primary shadow-sm">
                <div class="card-body">
                    <h5 class="card-title text-primary fw-bold">Total Dépenses 2025</h5>
                    <p class="display-6">
                        <?= number_format(total_depense_rubrique_2025(), 0, ',', ' ') ?> Ar
                    </p>
                    <a href="pages/Depense/indexDepense.php" class="btn btn-primary mt-2">Voir détails</a>

                </div>
            </div>
        </div>

        <!-- Déficit -->
        <div class="col-md-4">
            <div class="card border-primary shadow-sm">
                <div class="card-body">
                    <h5 class="card-title text-primary fw-bold">Déficit 2025</h5>
                    <p class="display-6">
                        <?= number_format(calc_deficit_2025(), 0, ',', ' ') ?> Ar
                    </p>
                    <a href="pages/Deficit/index.php" class="btn btn-primary mt-2">Voir détails</a>
                </div>
            </div>
        </div>

    </div>
</div>

<script src="bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>
