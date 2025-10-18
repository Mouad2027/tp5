<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Liste des Catégories</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1>Liste des Catégories</h1>
                    <a href="<c:url value='/categories/new'/>" class="btn btn-success">Nouvelle Catégorie</a>
                </div>
                
                <div class="card">
                    <div class="card-body">
                        <c:if test="${empty categories}">
                            <div class="alert alert-info text-center">
                                <h4>Aucune catégorie trouvée</h4>
                                <p>Commencez par ajouter une catégorie.</p>
                                <a href="<c:url value='/categories/new'/>" class="btn btn-success">Ajouter une Catégorie</a>
                            </div>
                        </c:if>
                        
                        <c:if test="${not empty categories}">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>Nom</th>
                                            <th>Description</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="category" items="${categories}">
                                            <tr>
                                                <td>${category.id}</td>
                                                <td><strong>${category.name}</strong></td>
                                                <td>${category.description}</td>
                                                <td>
                                                    <a href="<c:url value='/categories/edit/${category.id}'/>" class="btn btn-sm btn-outline-primary">Modifier</a>
                                                    <a href="<c:url value='/categories/delete/${category.id}'/>" class="btn btn-sm btn-outline-danger" 
                                                       onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette catégorie ?')">Supprimer</a>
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
                    <a href="<c:url value='/products'/>" class="btn btn-info">Gérer les Produits</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
