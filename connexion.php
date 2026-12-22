<?php
session_start();
require_once 'connexion_bdd.php';

$erreur = '';
$email = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email'] ?? '');
    $motDePasse = $_POST['mot_de_passe'] ?? '';

    $stmt = $pdo->prepare(
        'SELECT id_user, mot_de_passe, role
         FROM user
         WHERE email = :email'
    );

    $stmt->execute(['email' => $email]);
    $utilisateur = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($utilisateur && password_verify($motDePasse, $utilisateur['mot_de_passe'])) {
        session_regenerate_id(true);

        $_SESSION['id_user'] = $utilisateur['id_user'];
        $_SESSION['role'] = $utilisateur['role'];

        header('Location: index.php');
        exit;
    }

    $erreur = 'Email ou mot de passe incorrect.';
}
?>

<!doctype html>
<html lang="fr">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Connexion — Élégance Boutique</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main>
        <h1>Connexion</h1>

        <?php if ($erreur !== ''): ?>
            <p><?= ($erreur) ?></p>
        <?php endif; ?>

        <form method="post" action="connexion.php">
            <label for="email">Adresse email</label>
            <input
                type="email"
                id="email"
                name="email"
                value="<?=($email) ?>"
                required
            >

            <label for="mot_de_passe">Mot de passe</label>
            <input
                type="password"
                id="mot_de_passe"
                name="mot_de_passe"
                required
            >

            <button type="submit">Se connecter</button>
        </form>

        <p><a href="inscription.php">Créer un compte</a></p>
    </main>
</body>
</html>