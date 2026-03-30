<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${article.titre} - Journal</title>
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
        }

        .navbar-custom .nav-link:hover {
            color: white !important;
        }

        /* Article Content */
        .article-container {
            max-width: 900px;
            margin: 40px auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        .article-header {
            padding: 50px 50px 30px;
            background: linear-gradient(135deg, rgba(52, 152, 219, 0.05), rgba(231, 76, 60, 0.05));
        }

        .article-title {
            font-size: 2.5rem;
            font-weight: bold;
            color: var(--primary-color);
            margin-bottom: 20px;
            line-height: 1.3;
        }

        .article-meta {
            display: flex;
            align-items: center;
            gap: 30px;
            flex-wrap: wrap;
            color: #666;
            font-size: 1rem;
        }

        .article-meta i {
            margin-right: 8px;
            color: var(--secondary-color);
        }

        .category-badge {
            background: linear-gradient(135deg, var(--secondary-color), #5dade2);
            color: white;
            padding: 8px 20px;
            border-radius: 25px;
            font-weight: 600;
        }

        .article-body {
            padding: 40px 50px;
            font-size: 1.1rem;
            line-height: 1.9;
            color: var(--text-color);
        }

        .article-body p {
            margin-bottom: 1.5rem;
        }

        .article-body img {
            max-width: 100%;
            height: auto;
            border-radius: 10px;
            margin: 20px 0;
        }

        .article-body h2 {
            color: var(--primary-color);
            margin-top: 2rem;
            margin-bottom: 1rem;
            font-weight: bold;
        }

        .article-body h3 {
            color: var(--primary-color);
            margin-top: 1.5rem;
            margin-bottom: 0.8rem;
        }

        .back-button {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            color: var(--secondary-color);
            text-decoration: none;
            font-weight: 600;
            margin: 30px 0;
            padding: 12px 24px;
            border: 2px solid var(--secondary-color);
            border-radius: 25px;
            transition: all 0.3s ease;
        }

        .back-button:hover {
            background-color: var(--secondary-color);
            color: white;
            transform: translateX(-5px);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .article-header,
            .article-body {
                padding: 30px 25px;
            }

            .article-title {
                font-size: 1.8rem;
            }

            .article-body {
                font-size: 1rem;
            }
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
                        <a class="nav-link" href="${pageContext.request.contextPath}/public/">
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
                </ul>
            </div>
        </div>
    </nav>

    <!-- Article Content -->
    <div class="container">
        <a href="${pageContext.request.contextPath}/public/" class="back-button">
            <i class="bi bi-arrow-left"></i> Retour aux articles
        </a>

        <div class="article-container">
            <div class="article-header">
                <h1 class="article-title">${article.titre}</h1>
                <div class="article-meta">
                    <span>
                        <i class="bi bi-person-circle"></i>
                        ${article.auteur.nom}
                    </span>
                    <span>
                        <i class="bi bi-calendar3"></i>
                        ${article.datePublication}
                    </span>
                    <span class="category-badge">
                        <i class="bi bi-folder"></i>
                        ${article.categorie.nom}
                    </span>
                </div>
            </div>

            <div class="article-body">
                ${article.contenuHtml}
            </div>
        </div>

        <a href="${pageContext.request.contextPath}/public/" class="back-button">
            <i class="bi bi-arrow-left"></i> Retour aux articles
        </a>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
