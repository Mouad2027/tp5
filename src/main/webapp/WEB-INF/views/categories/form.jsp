<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>${category.id == 0 ? 'Nouvelle' : 'Modifier'} Catégorie</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 mx-auto">
                <div class="card">
                    <div class="card-header">
                        <h3>${category.id == 0 ? 'Nouvelle Catégorie' : 'Modifier la Catégorie'}</h3>
                    </div>
                    <div class="card-body">
                        <form action="<c:url value='${category.id == 0 ? "/categories/save" : "/categories/update"}'/>" method="post">
                            <c:if test="${category.id != 0}">
                                <input type="hidden" name="id" value="${category.id}">
                            </c:if>
                            
                            <div class="mb-3">
                                <label for="name" class="form-label">Nom de la catégorie</label>
                                <input type="text" class="form-control" id="name" name="name" 
                                       value="${category.name}" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="description" class="form-label">Description</label>
                                <textarea class="form-control" id="description" name="description" 
                                          rows="3">${category.description}</textarea>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="<c:url value='/categories'/>" class="btn btn-secondary me-md-2">Annuler</a>
                                <button type="submit" class="btn btn-success">
                                    ${category.id == 0 ? 'Créer' : 'Mettre à jour'}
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
