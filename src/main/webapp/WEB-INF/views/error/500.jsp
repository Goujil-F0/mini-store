<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Erreur 500</title>
</head>
<body>
<h2>Erreur ${pageContext.errorData.statusCode}</h2>
<p>${pageContext.errorData.message}</p>
<a href="login">Retour à l'accueil</a>
</body>
</html>
