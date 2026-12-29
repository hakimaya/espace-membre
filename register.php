<?php
require_once __DIR__ . '/config/database.php';
$stm = $pdo->query("SELECT id,name FROM formations");
$formations = $stm->fetchAll(PDO::FETCH_ASSOC);

if ($_SERVER['REQUEST_METHOD'] === 'POST')
{
    try {
        $name = trim($_POST['name'] ?? '');
        $prenom = trim($_POST['prenom'] ?? '');
        $email = trim($_POST['email'] ?? '');
        $password = $_POST['password'] ?? '';
        $formation_id = $_POST['formation_id'] ?? '';

        if (empty($name) || empty($prenom) || empty($email) || empty($password) || empty($formation_id))
        {
            echo "Veuillez remplir tous les champs";
        }
        elseif (!filter_var($email, FILTER_VALIDATE_EMAIL))
        {
            echo "Entrez un email valide";
        }
        elseif (strlen($password) < 8)
        {
            echo "Le mot de passe doit contenir au minimum 8 caractères";
        }
        elseif (!in_array($formation_id, array_column($formations, 'id')))
        {
            echo "Formation invalide";
        }
        else
        {
            $password_hash = password_hash($password, PASSWORD_DEFAULT);

            $stm = $pdo->prepare("INSERT INTO members (name,prenom,email,password_hash,formation_id)
            VALUES (:name,:prenom,:email,:password_hash,:formation_id)");

            $stm->execute([
                'name' => $name,
                'prenom' => $prenom,
                'email' => $email,
                'password_hash' => $password_hash,
                'formation_id' => $formation_id
            ]);

            header('Location: login.php');
            exit;
        }
    }
    catch (PDOException $e)
    {
        if (($e->errorInfo[1] ?? null) == 1062)
        {
            echo "Cet email est déjà utilisé";
        }
        else
        {
            echo "Une erreur est survenue";
        }
    }
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - Espace Membre</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>

<body class="min-h-screen bg-violet-50 flex items-center justify-center p-5">

    <main class="w-full max-w-lg bg-white rounded-3xl shadow-xl p-8">

        <div class="text-center mb-8">
            <h1 class="text-3xl font-bold text-violet-600">
                Espace Membre
            </h1>
            <p class="text-gray-500 mt-2">
                Créez votre compte pour rejoindre votre formation.
            </p>
        </div>

        <form action="register.php" method="POST" class="space-y-5">

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">

                <div>
                    <label for="name" class="block mb-2 text-sm font-medium">
                        Nom
                    </label>
                    <input type="text" name="name" id="name"
                        placeholder="Votre nom" maxlength="40" required
                        class="w-full border border-gray-300 rounded-xl px-4 py-3
                               outline-none focus:border-violet-500">
                </div>

                <div>
                    <label for="prenom" class="block mb-2 text-sm font-medium">
                        Prénom
                    </label>
                    <input type="text" name="prenom" id="prenom"
                        placeholder="Votre prénom" maxlength="40" required
                        class="w-full border border-gray-300 rounded-xl px-4 py-3
                               outline-none focus:border-violet-500">
                </div>

            </div>

            <div>
                <label for="email" class="block mb-2 text-sm font-medium">
                    Adresse email
                </label>
                <input type="email" name="email" id="email"
                    placeholder="exemple@gmail.com" maxlength="150" required
                    class="w-full border border-gray-300 rounded-xl px-4 py-3
                           outline-none focus:border-violet-500">
            </div>

            <div>
                <label for="password" class="block mb-2 text-sm font-medium">
                    Mot de passe
                </label>
                <input type="password" name="password" id="password"
                    placeholder="Minimum 8 caractères" minlength="8" required
                    class="w-full border border-gray-300 rounded-xl px-4 py-3
                           outline-none focus:border-violet-500">
            </div>

            <div>
                <label for="formation_id" class="block mb-2 text-sm font-medium">
                    Formation
                </label>

                <select name="formation_id" id="formation_id" required
                    class="w-full border border-gray-300 rounded-xl px-4 py-3
                           bg-white outline-none focus:border-violet-500">

                    <option value="">Choisissez votre formation</option>
                    <?php foreach($formations as $formation){ ?>
                    <option value="<?= (int) $formation['id'] ?>"><?= htmlspecialchars($formation['name'])?>
                    </option>
                    <?php } ?>
                </select>
            </div>

            <button type="submit"
                class="w-full bg-violet-600 hover:bg-violet-700 text-white
                       font-semibold py-3 rounded-xl transition cursor-pointer">
                S'inscrire
            </button>

        </form>

        <p class="text-center text-sm text-gray-500 mt-6">
            Vous avez déjà un compte ?
            <a href="login.php"
               class="text-violet-600 font-semibold hover:underline">
                Se connecter
            </a>
        </p>

    </main>

</body>
</html>