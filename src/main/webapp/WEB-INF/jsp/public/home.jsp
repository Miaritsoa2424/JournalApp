<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Journal - Accueil</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #e74c3c;
            --text-color: #333;
            --bg-color: #f8f9fa;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
        }

        /* Navigation Bar */
        .navbar-custom {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 1rem 0;
        }

        .navbar-custom .navbar-brand {
            font-size: 1.8rem;
            font-weight: bold;
            color: white !important;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .navbar-custom .nav-link {
            color: rgba(255,255,255,0.9) !important;
            font-weight: 500;
            margin: 0 10px;
            transition: all 0.3s ease;
            position: relative;
        }

        .navbar-custom .nav-link:hover {
            color: white !important;
            transform: translateY(-2px);
        }

        .navbar-custom .nav-link::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 0;
            height: 2px;
            background-color: white;
            transition: width 0.3s ease;
        }

        .navbar-custom .nav-link:hover::after {
            width: 80%;
        }

        /* Search Form */
        .search-form {
            position: relative;
        }

        .search-form input {
            border-radius: 25px;
            padding-right: 40px;
            border: none;
            background-color: rgba(255,255,255,0.9);
        }

        .search-form button {
            position: absolute;
            right: 5px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: transparent;
            color: var(--secondary-color);
        }

        /* Featured Article (Top Liked) */
        .featured-article {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            margin: 30px 0;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .featured-article:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.15);
        }

        .featured-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            background: linear-gradient(135deg, var(--accent-color), #ff6b6b);
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: bold;
            z-index: 2;
            box-shadow: 0 4px 10px rgba(231, 76, 60, 0.3);
        }

        .featured-content {
            padding: 40px;
            position: relative;
        }

        .featured-content h1 {
            font-size: 2.5rem;
            font-weight: bold;
            color: var(--primary-color);
            margin-bottom: 20px;
            cursor: pointer;
            transition: color 0.3s ease;
        }

        .featured-content h1:hover {
            color: var(--secondary-color);
        }

        .article-meta {
            color: #666;
            font-size: 0.95rem;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .article-meta i {
            margin-right: 5px;
            color: var(--secondary-color);
        }

        .article-excerpt {
            font-size: 1.1rem;
            line-height: 1.8;
            color: #555;
            margin-bottom: 20px;
        }

        .likes-count {
            background-color: #f8f9fa;
            padding: 10px 20px;
            border-radius: 10px;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            font-weight: 600;
            color: var(--accent-color);
        }

        .likes-count i {
            font-size: 1.5rem;
        }

        /* Suggestions Section */
        .suggestions-section {
            margin: 50px 0;
        }

        .section-title {
            font-size: 2rem;
            font-weight: bold;
            color: var(--primary-color);
            margin-bottom: 30px;
            position: relative;
            padding-bottom: 15px;
        }

        .section-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 80px;
            height: 4px;
            background: linear-gradient(90deg, var(--secondary-color), var(--accent-color));
            border-radius: 2px;
        }

        /* Article Cards */
        .article-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            margin-bottom: 30px;
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .article-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }

        .article-card-body {
            padding: 25px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .article-card h1 {
            font-size: 1.5rem;
            font-weight: bold;
            color: var(--primary-color);
            margin-bottom: 15px;
            cursor: pointer;
            transition: color 0.3s ease;
            line-height: 1.4;
        }

        .article-card h1:hover {
            color: var(--secondary-color);
        }

        .category-badge {
            background: linear-gradient(135deg, var(--secondary-color), #5dade2);
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 15px;
        }

        .article-card-excerpt {
            color: #666;
            font-size: 0.95rem;
            line-height: 1.6;
            margin-bottom: 20px;
            flex-grow: 1;
        }

        .article-card-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }

        .author-info {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #666;
            font-size: 0.9rem;
        }

        .card-likes {
            color: var(--accent-color);
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        /* Footer */
        .footer {
            background-color: var(--primary-color);
            color: white;
            padding: 30px 0;
            margin-top: 60px;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }

        .empty-state i {
            font-size: 5rem;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            color: #666;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar navbar-expand-lg navbar-custom">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/public/">
                <i class="bi bi-journal-text"></i> Journal
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/public/">
                            <i class="bi bi-house-door"></i> Accueil
                        </a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                            <i class="bi bi-folder"></i> Les Catégories
                        </a>
                        <ul class="dropdown-menu">
                            <c:forEach var="categorie" items="${categories}">
                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/public/?categorie=${categorie.id}">
                                        ${categorie.nom}
                                    </a>
                                </li>
                            </c:forEach>
                        </ul>
                    </li>
                    <li class="nav-item">
                        <form class="d-flex search-form" action="${pageContext.request.contextPath}/public/search" method="get">
                            <input class="form-control" type="search" name="q" placeholder="Rechercher..." aria-label="Search">
                            <button type="submit">
                                <i class="bi bi-search"></i>
                            </button>
                        </form>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container">
        <!-- Featured Article (Most Liked) -->
        <c:if test="${not empty topArticle}">
            <div class="featured-article">
                <div class="featured-badge">
                    <i class="bi bi-fire"></i> Plus Populaire
                </div>
                <div class="featured-content">
                    <a href="${pageContext.request.contextPath}/public/articles/${topArticle.article.slug}" style="text-decoration: none;">
                        <h1>${topArticle.article.titre}</h1>
                    </a>
                    <div class="article-meta">
                        <span>
                            <i class="bi bi-person-circle"></i>
                            ${topArticle.article.auteur.nom}
                        </span>
                        <span>
                            <i class="bi bi-calendar3"></i>
                            ${topArticle.article.datePublication}
                        </span>
                        <span class="category-badge">${topArticle.article.categorie.nom}</span>
                    </div>
                    <div class="article-excerpt">
                        <c:choose>
                            <c:when test="${not empty topArticle.article.metaDescription}">
                                ${topArticle.article.metaDescription}
                            </c:when>
                            <c:otherwise>
                                ${fn:substring(fn:replace(fn:replace(topArticle.article.contenuHtml, '<[^>]*>', ''), '&nbsp;', ' '), 0, 250)}...
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="likes-count">
                        <i class="bi bi-heart-fill"></i>
                        <span>${topArticle.likesCount} J'aime</span>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- Suggestions Section -->
        <div class="suggestions-section">
            <h2 class="section-title">
                <i class="bi bi-grid-3x3"></i> Autres Articles
            </h2>

            <c:choose>
                <c:when test="${not empty suggestions}">
                    <div class="row">
                        <c:forEach var="articleDTO" items="${suggestions}">
                            <div class="col-lg-4 col-md-6">
                                <div class="article-card">
                                    <div class="article-card-body">
                                        <span class="category-badge">${articleDTO.article.categorie.nom}</span>
                                        <a href="${pageContext.request.contextPath}/public/articles/${articleDTO.article.slug}" style="text-decoration: none;">
                                            <h1>${articleDTO.article.titre}</h1>
                                        </a>
                                        <div class="article-card-excerpt">
                                            <c:choose>
                                                <c:when test="${not empty articleDTO.article.metaDescription}">
                                                    ${fn:substring(articleDTO.article.metaDescription, 0, 120)}...
                                                </c:when>
                                                <c:otherwise>
                                                    ${fn:substring(fn:replace(fn:replace(articleDTO.article.contenuHtml, '<[^>]*>', ''), '&nbsp;', ' '), 0, 120)}...
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="article-card-footer">
                                            <div class="author-info">
                                                <i class="bi bi-person"></i>
                                                <span>${articleDTO.article.auteur.nom}</span>
                                            </div>
                                            <div class="card-likes">
                                                <i class="bi bi-heart-fill"></i>
                                                <span>${articleDTO.likesCount}</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <i class="bi bi-inbox"></i>
                        <h3>Aucun article disponible</h3>
                        <p>Il n'y a pas encore d'articles publiés.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container text-center">
            <p class="mb-0">
                &copy; 2026 Journal App. Tous droits réservés.
            </p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
