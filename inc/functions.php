<?php
require("connexion.php");
    function total_2025($TabName){
        $rqt=sprintf("select SUM(montant_2025) as total from %s",$TabName) ;
        $resultat=mysqli_query(dbconnect(),$rqt);
        $data=mysqli_fetch_assoc($resultat);
        return $data['total'];
    }
    function total_recette_2025(){
        $rqt=("select titre from TabRecetteNames");
        $resultat=mysqli_query(dbconnect(),$rqt);
        $tempoTotal=0;
        while ($data=mysqli_fetch_assoc($resultat)) {
           $tempoTotal=$tempoTotal+total_2025($data['titre']);
           //return $data['titre'];
        }
        return $tempoTotal;
    }
    function total_depense_rubrique_2025(){
        $total=total_2025("depenses_rubriques");
        return $total;
    }
    function calc_deficit_2025(){
        $source=total_recette_2025();
        $depense=total_depense_rubrique_2025();
        $deficit=$depense-$source;
        return $deficit;
    }
function Recettes_fisc_int(){
    $req ="select * from recettes_fiscales_interieures;";
       $resultat = mysqli_query(dbconnect(),$req);

    return $resultat;
}
function Recettes_dou(){
    $req = "select * from recettes_douanieres;";
    $resultat = mysqli_query(dbconnect(),$req);
    return $resultat;
}
function Recettes_non_fisc(){
    $req = "select * from recettes_non_fiscales;";
    $resultat = mysqli_query(dbconnect(),$req);
    return $resultat;
}
function Depense_par_rubrique(){
    $req = "select * from depenses_rubriques;";
    $resultat = mysqli_query(dbconnect(),$req);
    return $resultat;
}
function Depense_par_admin(){
    $req = "select * from budget_ministeres";
    $resultat = mysqli_query(dbconnect(),$req);
    return $resultat;
}



?>