<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mini-Store</title>
    <!-- Tailwind CSS via CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<!-- NAVBAR -->
<nav class="bg-blue-600 text-white px-6 py-4 flex justify-between items-center shadow">
    <div class="text-xl font-bold">Mini-Store</div>

    <div class="space-x-4">
        <a href="${pageContext.request.contextPath}/products" class="hover:underline">Produits</a>

        <c:if test="${not empty sessionScope.user}">
            <a href="${pageContext.request.contextPath}/logout"
               class="bg-red-500 px-3 py-1 rounded hover:bg-red-600">Déconnexion</a>
        </c:if>

        <c:if test="${empty sessionScope.user}">
            <a href="${pageContext.request.contextPath}/login"
               class="bg-green-500 px-3 py-1 rounded hover:bg-green-600">Connexion</a>
        </c:if>
    </div>
</nav>

<!-- CONTENU DE LA PAGE -->
<div class="p-6">
    <%-- Contenu spécifique de la page --%>
    <jsp:include page="${contentPage}" />
</div>

</body>
</html>
