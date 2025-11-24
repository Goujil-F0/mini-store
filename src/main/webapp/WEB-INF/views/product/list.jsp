<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="../_layout.jsp"/>
<%
    request.setAttribute("contentPage", "list_content.jsp");
    request.getRequestDispatcher("/WEB-INF/views/_layout.jsp").forward(request, response);
%>

<div class="container mx-auto p-6">
    <div class="flex justify-between items-center mb-4">
        <h1 class="text-2xl font-bold">Liste des produits</h1>
        <a href="${pageContext.request.contextPath}/products?action=new"
           class="bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600">Ajouter</a>
    </div>

    <c:if test="${not empty products}">
        <table class="min-w-full bg-white border">
            <thead>
            <tr>
                <th class="py-2 px-4 border-b">ID</th>
                <th class="py-2 px-4 border-b">Nom</th>
                <th class="py-2 px-4 border-b">Prix</th>
                <th class="py-2 px-4 border-b">Description</th>
                <th class="py-2 px-4 border-b">Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${products}">
                <tr class="hover:bg-gray-100">
                    <td class="py-2 px-4 border-b">${p.id}</td>
                    <td class="py-2 px-4 border-b">${p.name}</td>
                    <td class="py-2 px-4 border-b">${p.price}</td>
                    <td class="py-2 px-4 border-b">${p.description}</td>
                    <td class="py-2 px-4 border-b space-x-2">
                        <a href="${pageContext.request.contextPath}/products?action=edit&id=${p.id}"
                           class="bg-yellow-500 text-white px-2 py-1 rounded hover:bg-yellow-600">Modifier</a>

                        <form action="${pageContext.request.contextPath}/products" method="post" class="inline">
                            <input type="hidden" name="action" value="delete"/>
                            <input type="hidden" name="id" value="${p.id}"/>
                            <button type="submit"
                                    class="bg-red-500 text-white px-2 py-1 rounded hover:bg-red-600"
                                    onclick="return confirm('Voulez-vous vraiment supprimer ce produit ?');">
                                Supprimer
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </c:if>

    <c:if test="${empty products}">
        <p class="text-gray-500">Aucun produit disponible.</p>
    </c:if>
</div>
