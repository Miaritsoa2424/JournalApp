package com.journal.journalapp.service;

import com.journal.journalapp.model.Articles;
import com.journal.journalapp.model.Auteur;
import com.journal.journalapp.model.Categorie;
import com.journal.journalapp.repository.ArticlesRepository;
import com.journal.journalapp.repository.AuteurRepository;
import com.journal.journalapp.repository.CategorieRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class ArticleService {

    @Autowired
    private ArticlesRepository articlesRepository;

    @Autowired
    private CategorieRepository categorieRepository;

    @Autowired
    private AuteurRepository auteurRepository;

    public List<Categorie> getAllCategories() {
        return categorieRepository.findAll();
    }

    public List<Auteur> getAllAuteurs() {
        return auteurRepository.findAll();
    }

    @Transactional
    public Articles saveArticle(Articles article) {
        // Générer le slug à partir du titre si nécessaire
        if (article.getSlug() == null || article.getSlug().isEmpty()) {
            article.setSlug(generateSlug(article.getTitre()));
        }

        // Définir la date de création si non définie
        if (article.getDateCreation() == null) {
            article.setDateCreation(LocalDateTime.now());
        }

        return articlesRepository.save(article);
    }

    private String generateSlug(String titre) {
        return titre.toLowerCase()
                .replaceAll("[àáâãäå]", "a")
                .replaceAll("[èéêë]", "e")
                .replaceAll("[ìíîï]", "i")
                .replaceAll("[òóôõö]", "o")
                .replaceAll("[ùúûü]", "u")
                .replaceAll("[^a-z0-9]+", "-")
                .replaceAll("^-|-$", "");
    }

    public List<Articles> getAllArticles() {
        return articlesRepository.findAll();
    }
}
