<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>${product.id == 0 ? 'Nouveau' : 'Modifier'} Produit</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 mx-auto">
                <div class="card">
                    <div class="card-header">
                        <h3>${product.id == 0 ? 'Nouveau Produit' : 'Modifier le Produit'}</h3>
                    </div>
                    <div class="card-body">
                        <form action="<c:url value='${product.id == 0 ? "/products/save" : "/products/update"}'/>" method="post">
                            <c:if test="${product.id != 0}">
                                <input type="hidden" name="id" value="${product.id}">
                            </c:if>
                            
                            <div class="mb-3">
                                <label for="name" class="form-label">Nom du produit</label>
                                <input type="text" class="form-control" id="name" name="name" 
                                       value="${product.name}" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="price" class="form-label">Prix</label>
                                <div class="input-group">
                                    <input type="number" class="form-control" id="price" name="price" 
                                           value="${product.price}" step="0.01" min="0" required>
                                    <span class="input-group-text">€</span>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="categoryId" class="form-label">Catégorie</label>
                                <select class="form-select" id="categoryId" name="categoryId" required>
                                    <option value="">Sélectionner une catégorie</option>
                                    <c:forEach var="category" items="${categories}">
                                        <option value="${category.id}" 
                                                ${product.category != null && product.category.id == category.id ? 'selected' : ''}>
                                            ${category.name}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="<c:url value='/products'/>" class="btn btn-secondary me-md-2">Annuler</a>
                                <button type="submit" class="btn btn-primary">
                                    ${product.id == 0 ? 'Créer' : 'Mettre à jour'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
