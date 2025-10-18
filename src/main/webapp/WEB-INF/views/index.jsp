<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Spring Hibernate Demo</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-12">
                <h1 class="text-center mb-4">Spring Hibernate Demo</h1>
                <div class="card">
                    <div class="card-body">
                        <h2 class="card-title">Gestion des Produits et Catégories</h2>
                        <p class="card-text">Application de démonstration utilisant Spring MVC et Hibernate.</p>
                        <div class="row mt-4">
                            <div class="col-md-6">
                                <div class="card">
                                    <div class="card-body text-center">
                                        <h5 class="card-title">Produits</h5>
                                        <p class="card-text">Gérer les produits avec leurs catégories</p>
                                        <a href="<c:url value='/products'/>" class="btn btn-primary">Voir les Produits</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="card">
                                    <div class="card-body text-center">
                                        <h5 class="card-title">Catégories</h5>
                                        <p class="card-text">Gérer les catégories de produits</p>
                                        <a href="<c:url value='/categories'/>" class="btn btn-success">Voir les Catégories</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
