package com.journal.journalapp.controller;

import com.journal.journalapp.model.Articles;
import com.journal.journalapp.model.Auteur;
import com.journal.journalapp.model.Categorie;
import com.journal.journalapp.service.ArticleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/articles")
public class ArticleController {

    @Autowired
    private ArticleService articleService;

    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("article", new Articles());
        model.addAttribute("categories", articleService.getAllCategories());
        model.addAttribute("auteurs", articleService.getAllAuteurs());
        return "articles/add";
    }

    @PostMapping("/add")
    public String addArticle(@ModelAttribute Articles article,
                           @RequestParam Long categorieId,
                           @RequestParam Long auteurId,
                           @RequestParam(required = false) String publier,
                           RedirectAttributes redirectAttributes) {
        try {
            // Récupérer la catégorie et l'auteur
            Categorie categorie = new Categorie();
            categorie.setId(categorieId);
            article.setCategorie(categorie);

            Auteur auteur = new Auteur();
            auteur.setId(auteurId);
            article.setAuteur(auteur);

            // Sauvegarder l'article avec publication si demandé
            articleService.saveArticle(article, publier != null);

            redirectAttributes.addFlashAttribute("success", "Article ajouté avec succès!");
            return "redirect:/articles/list";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Erreur lors de l'ajout de l'article: " + e.getMessage());
            return "redirect:/articles/add";
        }
    }

    @GetMapping("/list")
    public String listArticles(Model model) {
        model.addAttribute("articles", articleService.getAllArticles());
        return "articles/list";
    }
}
