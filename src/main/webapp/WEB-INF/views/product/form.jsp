<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="/WEB-INF/views/_layout.jsp" />
<%
    request.setAttribute("contentPage", "form_content.jsp");
    request.getRequestDispatcher("/WEB-INF/views/_layout.jsp").forward(request, response);
%>

<div class="container mx-auto mt-10 max-w-lg">
    <h1 class="text-2xl font-bold mb-5">
        <c:choose>
            <c:when test="${not empty product}">Modifier le produit</c:when>
            <c:otherwise>Créer un nouveau produit</c:otherwise>
        </c:choose>
    </h1>

    <c:if test="${not empty error}">
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                ${error}
        </div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/products">
        <c:if test="${not empty product}">
            <input type="hidden" name="action" value="update"/>
            <input type="hidden" name="id" value="${product.id}" />
        </c:if>
        <c:if test="${empty product}">
            <input type="hidden" name="action" value="create"/>
        </c:if>

        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="name">Nom</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"
                   type="text" name="name" id="name"
                   value="${product.name}" required />
        </div>

        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="price">Prix</label>
            <input class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"
                   type="number" step="0.01" name="price" id="price"
                   value="${product.price}" required />
        </div>

        <div class="mb-4">
            <label class="block text-gray-700 font-bold mb-2" for="description">Description</label>
            <textarea class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"
                      name="description" id="description">${product.description}</textarea>
        </div>

        <button type="submit" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
            <c:choose>
                <c:when test="${not empty product}">Mettre à jour</c:when>
                <c:otherwise>Créer</c:otherwise>
            </c:choose>
        </button>
    </form>
</div>
