<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion - MiniStore</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen flex items-center justify-center
             bg-gradient-to-br from-[#a2d2ff] via-[#bde0fe] via-[#ffafcc] via-[#ffc8dd] to-[#cdb4db]
             animate-gradientBackground">

<!-- Formulaire -->
<div class="bg-white bg-opacity-90 rounded-3xl shadow-2xl p-10 w-96 flex flex-col gap-6 transform transition-transform duration-500 hover:scale-105">
    <h1 class="text-4xl font-extrabold text-center text-[#cdb4db] animate-pulse">Connexion</h1>

    <div class="flex flex-col gap-2">
        <label for="email" class="text-gray-700 font-medium">Email</label>
        <input type="email" id="email" placeholder="Entrez votre email"
               class="p-3 rounded-xl border border-gray-300 focus:ring-2 focus:ring-[#bde0fe] outline-none transition-shadow shadow-sm hover:shadow-md">
    </div>

    <div class="flex flex-col gap-2">
        <label for="password" class="text-gray-700 font-medium">Mot de passe</label>
        <input type="password" id="password" placeholder="Entrez votre mot de passe"
               class="p-3 rounded-xl border border-gray-300 focus:ring-2 focus:ring-[#bde0fe] outline-none transition-shadow shadow-sm hover:shadow-md">
    </div>

    <button class="bg-[#ffafcc] text-white font-bold py-3 rounded-xl hover:bg-[#ffc8dd] transition-colors shadow-md hover:shadow-lg transform hover:-translate-y-1 duration-300">
        Se connecter
    </button>

    <p class="text-center text-gray-700">
        Pas encore inscrit ?
        <a href="register.jsp" class="text-[#cdb4db] font-semibold hover:underline hover:text-[#ffafcc] transition-colors">S'inscrire</a>
    </p>
</div>

<!-- Animation gradient -->
<style>
    @keyframes gradientBackground {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }
    .animate-gradientBackground {
        background-size: 400% 400%;
        animation: gradientBackground 15s ease infinite;
    }
</style>

</body>
</html>
