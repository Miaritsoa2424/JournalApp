<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Articles</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .content-container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            padding: 30px;
            margin-top: 30px;
            margin-bottom: 30px;
        }
        .article-card {
            transition: transform 0.2s;
            border-left: 4px solid #007bff;
        }
        .article-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="content-container">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2><i class="bi bi-newspaper"></i> Liste des Articles</h2>
                <a href="${pageContext.request.contextPath}/articles/add" class="btn btn-primary">
                    <i class="bi bi-plus-circle"></i> Nouvel Article
                </a>
            </div>

            <c:if test="${not empty success}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle"></i> ${success}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:choose>
                <c:when test="${empty articles}">
                    <div class="text-center py-5">
                        <i class="bi bi-inbox" style="font-size: 4rem; color: #ccc;"></i>
                        <p class="text-muted mt-3">Aucun article disponible.</p>
                        <a href="${pageContext.request.contextPath}/articles/add" class="btn btn-primary">
                            Créer votre premier article
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="row">
                        <c:forEach var="article" items="${articles}">
                            <div class="col-md-6 col-lg-4 mb-4">
                                <div class="card article-card h-100">
                                    <div class="card-body">
                                        <h5 class="card-title">${article.titre}</h5>
                                        <p class="card-text">
                                            <small class="text-muted">
                                                <i class="bi bi-person"></i> ${article.auteur.nom}<br>
                                                <i class="bi bi-folder"></i> ${article.categorie.nom}<br>
                                                <i class="bi bi-calendar"></i>
                                                <%-- <fmt:formatDate value="${article.dateCreation}" pattern="dd/MM/yyyy HH:mm"/> --%>
                                            </small>
                                        </p>
                                        <div class="card-text">
                                            <c:if test="${not empty article.metaDescription}">
                                                <p class="text-muted small">${article.metaDescription}</p>
                                            </c:if>
                                        </div>
                                    </div>
                                    <div class="card-footer bg-transparent">
                                        <div class="d-flex justify-content-between">
                                            <span class="badge bg-info">${article.slug}</span>
                                            <div>
                                                <button class="btn btn-sm btn-outline-primary" title="Voir">
                                                    <i class="bi bi-eye"></i>
                                                </button>
                                                <button class="btn btn-sm btn-outline-warning" title="Modifier">
                                                    <i class="bi bi-pencil"></i>
                                                </button>
                                                <button class="btn btn-sm btn-outline-danger" title="Supprimer">
                                                    <i class="bi bi-trash"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
