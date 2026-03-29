<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un Article</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .form-container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            padding: 30px;
            margin-top: 30px;
            margin-bottom: 30px;
        }
        .form-header {
            border-bottom: 2px solid #007bff;
            padding-bottom: 15px;
            margin-bottom: 25px;
        }
        .required::after {
            content: "*";
            color: red;
            margin-left: 5px;
        }
    </style>


     <script src="https://cdn.tiny.cloud/1/vtu0zp1z7rkp0ym8rbgnn5yw9qfkn0pgffvz1f2wgj9ycs4v/tinymce/6/tinymce.min.js" referrerpolicy="origin"></script>

    <script>
        tinymce.init({
            selector: '#contenu',
            height: 400,
            menubar: true,
            plugins: [
                'advlist', 'autolink', 'lists', 'link', 'image', 'charmap',
                'preview', 'anchor', 'searchreplace', 'visualblocks',
                'code', 'fullscreen', 'insertdatetime', 'media', 'table',
                'help', 'wordcount'
            ],
            toolbar: 'undo redo | formatselect | bold italic backcolor | \
                      alignleft aligncenter alignright alignjustify | \
                      bullist numlist outdent indent | removeformat | help'
        });
    </script>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="form-container">
                    <div class="form-header">
                        <h2><i class="bi bi-file-earmark-plus"></i> Ajouter un Nouvel Article</h2>
                    </div>

                    <!-- Messages d'alerte -->
                    <c:if test="${not empty success}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <i class="bi bi-check-circle"></i> ${success}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="bi bi-exclamation-triangle"></i> ${error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/articles/add" method="post">
                        <div class="row">
                            <div class="col-md-8">
                                <div class="mb-3">
                                    <label for="titre" class="form-label required">Titre de l'article</label>
                                    <input type="text" class="form-control" id="titre" name="titre" required
                                           placeholder="Entrez le titre de votre article">
                                </div>
                            </div>

                            <div class="col-md-4">
                                <div class="mb-3">
                                    <label for="slug" class="form-label">Slug (optionnel)</label>
                                    <input type="text" class="form-control" id="slug" name="slug"
                                           placeholder="auto-généré si vide">
                                    <small class="text-muted">Laissez vide pour générer automatiquement</small>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label for="categorieId" class="form-label required">Catégorie</label>
                                    <select class="form-select" id="categorieId" name="categorieId" required>
                                        <option value="">Sélectionnez une catégorie</option>
                                        <c:forEach var="categorie" items="${categories}">
                                            <option value="${categorie.id}">${categorie.nom}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label for="auteurId" class="form-label required">Auteur</label>
                                    <select class="form-select" id="auteurId" name="auteurId" required>
                                        <option value="">Sélectionnez un auteur</option>
                                        <c:forEach var="auteur" items="${auteurs}">
                                            <option value="${auteur.id}">${auteur.nom}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="metaDescription" class="form-label">Meta Description</label>
                            <textarea class="form-control" id="metaDescription" name="metaDescription"
                                      rows="2" placeholder="Description courte pour le SEO (optionnel)"></textarea>
                            <small class="text-muted">Recommandé : 150-160 caractères</small>
                        </div>
                         <label for="contenu">Contenu :</label><br>
                            <textarea id="contenu" name="contenu"></textarea><br><br>
                        <%-- <div class="mb-3">
                            <label for="contenuHtml" class="form-label required">Contenu de l'article</label>
                            <textarea class="form-control" id="contenuHtml" name="contenuHtml"
                                      rows="12" required placeholder="Rédigez le contenu de votre article ici..."></textarea>
                        </div> --%>

                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" id="publier" name="publier">
                            <label class="form-check-label" for="publier">
                                Publier immédiatement
                            </label>
                        </div>

                        <div class="d-flex justify-content-between align-items-center">
                            <a href="${pageContext.request.contextPath}/articles/list" class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> Retour
                            </a>
                            <div>
                                <button type="reset" class="btn btn-outline-warning me-2">
                                    <i class="bi bi-arrow-counterclockwise"></i> Réinitialiser
                                </button>
                                <button type="submit" class="btn btn-primary">
                                    <i class="bi bi-save"></i> Enregistrer l'article
                                </button>
                            </div>
                        </div>

                        
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Générer automatiquement le slug depuis le titre
        document.getElementById('titre').addEventListener('input', function() {
            const slugInput = document.getElementById('slug');
            if (!slugInput.value || slugInput.value === '') {
                const titre = this.value;
                const slug = titre.toLowerCase()
                    .normalize('NFD').replace(/[\u0300-\u036f]/g, '')
                    .replace(/[^a-z0-9]+/g, '-')
                    .replace(/^-|-$/g, '');
                slugInput.value = slug;
            }
        });
    </script>
</body>
</html>
