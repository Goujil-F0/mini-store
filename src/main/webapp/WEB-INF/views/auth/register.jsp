<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscription</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen flex items-center justify-center
             bg-gradient-to-br from-[#a2d2ff] via-[#bde0fe] to-[#ffafcc]">

<div class="bg-white/80 backdrop-blur-md p-8 rounded-2xl shadow-lg w-full max-w-md">
    <h2 class="text-3xl font-bold text-center mb-6 text-purple-800">Inscription</h2>

    <c:if test="${not empty error}">
        <p class="text-red-600 text-center mb-4">${error}</p>
    </c:if>

    <form action="register" method="post" class="space-y-4">
        <div>
            <label class="block text-gray-700 font-semibold">Nom d'utilisateur :</label>
            <input type="text" name="username" required
                   class="w-full px-4 py-2 mt-1 rounded-lg border border-gray-300
                          focus:outline-none focus:ring-2 focus:ring-purple-400">
        </div>

        <div>
            <label class="block text-gray-700 font-semibold">Email :</label>
            <input type="email" name="email" required
                   class="w-full px-4 py-2 mt-1 rounded-lg border border-gray-300
                          focus:outline-none focus:ring-2 focus:ring-purple-400">
        </div>

        <div>
            <label class="block text-gray-700 font-semibold">Mot de passe :</label>
            <input type="password" name="password" required
                   class="w-full px-4 py-2 mt-1 rounded-lg border border-gray-300
                          focus:outline-none focus:ring-2 focus:ring-purple-400">
        </div>

        <button type="submit"
                class="w-full bg-[#cdb4db] hover:bg-[#ffc8dd] text-white font-bold py-2 px-4 rounded-lg transition-colors">
            S'inscrire
        </button>
    </form>

    <p class="mt-4 text-center text-gray-700">
        Déjà inscrit ?
        <a href="login" class="text-purple-800 font-semibold hover:underline">Se connecter</a>
    </p>
</div>

</body>
</html>
