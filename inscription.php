<?php
require_once 'connexion_bdd.php';

$erreur = '';
$nom = '';
$prenom = '';
$email = '';
$telephone = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nom = $_POST['nom_user'] ?? '';
    $prenom = $_POST['prenom_user'] ?? '';
    $email = $_POST['email'] ?? '';
    $telephone = $_POST['telephone'] ?? '';
    $motDePasse = $_POST['mot_de_passe'] ?? '';

    if ($nom === '' || $prenom === '' || $email === '' || $telephone === '' || $motDePasse === '') {
        $erreur = 'Remplis tous les champs.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $erreur = 'Entre une adresse email valide.';
    } elseif (strlen($motDePasse) < 8) {
        $erreur = 'Le mot de passe doit contenir au moins 8 caractères.';
    } else {
        $verifier = $pdo->prepare(
            'SELECT id_user FROM user WHERE email = :email OR telephone = :telephone'
        );
        $verifier->execute([
            'email' => $email,
            'telephone' => $telephone
        ]);

        if ($verifier->fetch()) {
            $erreur = 'Cette adresse email ou ce téléphone est déjà utilisé.';
        } else {
            $motDePasseHache = password_hash($motDePasse);

            $insertion = $pdo->prepare(
                'INSERT INTO user
                    (nom_user, prenom_user, email, telephone, mot_de_passe, role)
                 VALUES
                    (:nom, :prenom, :email, :telephone, :mot_de_passe, :role)'
            );

            $insertion->execute([
                'nom' => $nom,
                'prenom' => $prenom,
                'email' => $email,
                'telephone' => $telephone,
                'mot_de_passe' => $motDePasseHache,
                'role' => 'client'
            ]);

            header('Location: index.php?inscription=ok');
            exit;
        }
    }
}
?>

<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Créer un compte — Élégance Boutique</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main>
        <h1>Elegance Boutique</h1>
        <h3>Bienvenu chez Elegance Boutique</h3>

        <?php if ($erreur !== ''): ?>
            <p><?=($erreur) ?></p>
        <?php endif; ?>

        <form method="post" action="inscription.php">
            <label for="nom_user">Nom</label>
            <input
                type="text"
                id="nom_user"
                name="nom_user"
                maxlength="50"
                value="<?= ($nom) ?>"
                required
            >

            <label for="prenom_user">Prénom</label>
            <input
                type="text"
                id="prenom_user"
                name="prenom_user"
                maxlength="50"
                value="<?= ($prenom) ?>"
                required
            >

            <label for="email">Adresse email</label>
            <input
                type="email"
                id="email"
                name="email"
                maxlength="100"
                value="<?=($email) ?>"
                required
            >

            <label for="telephone">Téléphone</label>
            <input
                type="tel"
                id="telephone"
                name="telephone"
                maxlength="20"
                value="<?= ($telephone) ?>"
                required
            >

            <label for="mot_de_passe">Mot de passe</label>
            <input
                type="password"
                id="mot_de_passe"
                name="mot_de_passe"
                minlength="8"
                required
            >

            <button type="submit">Créer mon compte</button>
        </form>

        <p><a href="connexion.php">Avez vous déjà un compte?</a></p>
    </main>
</body>
</html>