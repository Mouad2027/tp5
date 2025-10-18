<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Liste des Produits</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1>Liste des Produits</h1>
                    <a href="<c:url value='/products/new'/>" class="btn btn-primary">Nouveau Produit</a>
                </div>
                
                <div class="card">
                    <div class="card-body">
                        <c:if test="${empty products}">
                            <div class="alert alert-info text-center">
                                <h4>Aucun produit trouvé</h4>
                                <p>Commencez par ajouter un produit.</p>
                                <a href="<c:url value='/products/new'/>" class="btn btn-primary">Ajouter un Produit</a>
                            </div>
                        </c:if>
                        
                        <c:if test="${not empty products}">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>Nom</th>
                                            <th>Prix</th>
                                            <th>Catégorie</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="product" items="${products}">
                                            <tr>
                                                <td>${product.id}</td>
                                                <td>${product.name}</td>
                                                <td>${product.price} €</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${product.category != null}">
                                                            <span class="badge bg-secondary">${product.category.name}</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted">Aucune catégorie</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <a href="<c:url value='/products/edit/${product.id}'/>" class="btn btn-sm btn-outline-primary">Modifier</a>
                                                    <a href="<c:url value='/products/delete/${product.id}'/>" class="btn btn-sm btn-outline-danger" 
                                                       onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce produit ?')">Supprimer</a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:if>
                    </div>
                </div>
                
                <div class="mt-3">
                    <a href="<c:url value='/'/>" class="btn btn-secondary">Retour à l'accueil</a>
                    <a href="<c:url value='/categories'/>" class="btn btn-info">Gérer les Catégories</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
