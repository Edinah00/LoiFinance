<?php 
require("../../inc/functions.php");
error_reporting(E_ALL);
ini_set('display_errors',1);
ini_set('display_startup_errors',1);

$result = investiment_deficit();
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Déficit 2025</title>
    <link href="../../bootstrap/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">

    <h2 class="text-center text-danger fw-bold mb-4">Déficit Budgétaire 2025</h2>

    <!-- Carte déficit total -->
    <div class="card border-danger shadow-sm mb-4">
        <div class="card-body text-center">
            <h5 class="card-title fw-bold text-danger">Déficit Total</h5>
            <p class="fs-3">
                <?= number_format(calc_deficit_2025(), 0, ',', ' ') ?> Ar
            </p>
        </div>
    </div>

    <h4 class="fw-bold">Investissements financés par déficit</h4>

    <div class="row g-3">
        <?php while ($data = mysqli_fetch_assoc($result)) { ?>
            <div class="col-md-4">
                <div class="card shadow-sm">
                    <div class="card-body">
                        <h6 class="card-title fw-bold text-primary">
                            <?= $data['nom_projet'] ?>
                        </h6>
                        <p class="text-muted">
                            Montant : <?= number_format($data['montant_2025'], 0, ',', ' ') ?> Ar
                        </p>
                    </div>
                </div>
            </div>
        <?php } ?>
    </div>

</div>

<script src="../../bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>
