<?php
require_once 'connexion_bdd.php';
$sql = "
    SELECT
        p.id_produit,
        p.nom_produit,
        p.statut_produit,
        p.description,
        p.prix,
        pi.chemin_image
    FROM produit AS p
    INNER JOIN categorie AS c
        ON c.id_categorie=p.id_categorie
    LEFT JOIN produit_image AS pi
        ON pi.id_produit=p.id_produit
    WHERE p.statut_produit = TRUE
      AND c.statut_categorie = TRUE
    ORDER BY p.nom_produit
";
$stmt = $pdo->prepare($sql);
$stmt->execute();
$produits = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8">
    <title>Elegance Boutique</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h3>Elegance Boutique</h3>
    <h5>Aceuil-Catalogue</h5>
    <h3>Découvrez notre collection</h3>
    <h5>Des vetements pour tous les styles et toutes les envies</h5>

    <?php if (count($produits)===0): ?>
        <p>Aucun produit disponible pour le moment</p>
    <?php else: ?>
        <div class="categorie">
            <?php foreach ($produits as $produit):  ?>
                <div class="produit">
                    <?php if (!empty($produit['chemin_image'])): ?>
                        <img  src="<?=($produit['chemin_image'])?>" alt="<?=($produit['nom_produit'])?>">
                    <?php endif; ?>
                    <h3><?=($produit['nom_produit'])?></h3>
                    <a href="produit.php?id=<?= (int) $produit['id_produit'] ?>"><?=($produit['nom_produit']) ?></a>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</body>
