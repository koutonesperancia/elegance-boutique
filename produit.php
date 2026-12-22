<?php
require_once 'connexion_bdd.php';

$idProduit = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

if (!$idProduit) {
    exit('Identifiant de produit invalide.');
}

$sql = "
    SELECT
        p.id_produit,
        p.nom_produit,
        p.description,
        p.prix,
        p.statut_produit
    FROM produit AS p
    INNER JOIN categorie AS c
        ON c.id_categorie = p.id_categorie
    WHERE p.id_produit = :id
      AND p.statut_produit = TRUE
      AND c.statut_categorie = TRUE
";

$stmt = $pdo->prepare($sql);
$stmt->execute(['id' => $idProduit]);
$produit = $stmt->fetch(PDO::FETCH_ASSOC);


$sqlImages = "
    SELECT chemin_image
    FROM produit_image
    WHERE id_produit = :id
";

$stmtImages = $pdo->prepare($sqlImages);
$stmtImages->execute(['id' => $idProduit]);
$images = $stmtImages->fetchAll(PDO::FETCH_ASSOC);

$sqlTaille = "
    SELECT 
        taille,
        stock
    FROM produit_taille
    WHERE id_produit = :id
";
$stmtTaille = $pdo->prepare($sqlTaille);
$stmtTaille->execute(['id' => $idProduit]);
$tailles = $stmtTaille->fetchALL(PDO::FETCH_ASSOC);
?>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= ($produit['nom_produit']) ?></title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main>
        <p><a href="index.php">Retour au catalogue</a></p>

        <h1>
            <?= ($produit['nom_produit']) ?>
        </h1>
        <div class="photos-produit">
            <?php foreach ($images as $image): ?>
                <img src="<?= ($image['chemin_image']) ?>" alt="<?= ($produit['nom_produit']) ?>">
            <?php endforeach; ?>
        </div>

        <p>
            Description<?= ($produit['description']) ?>
        </p>
        <p>Statut:<?=($produit['statut_produit'])?></p>
        <p>Prix :<?=(int) $produit['prix'] ?> FCFA</p>
        <div class="taille_produit">
            <?php foreach ($tailles as $taille): ?> 
                <p>Taille:<?=($taille['taille'])?></p>
                <p>Stock:<?=($taille['stock'])?></p>
            <?php endforeach; ?>
        </div>
    </main>
</body>
</html>