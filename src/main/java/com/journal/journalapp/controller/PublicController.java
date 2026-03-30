package com.journal.journalapp.controller;

import com.journal.journalapp.dto.ArticleWithLikesDTO;
import com.journal.journalapp.model.Articles;
import com.journal.journalapp.service.ArticleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/public")
public class PublicController {

    @Autowired
    private ArticleService articleService;

    @GetMapping("/")
    public String home(Model model) {
        List<ArticleWithLikesDTO> articlesWithLikes = articleService.getPublishedArticlesWithLikes();

        // Récupérer l'article le plus liké (le premier de la liste)
        ArticleWithLikesDTO topArticle = articlesWithLikes.isEmpty() ? null : articlesWithLikes.get(0);

        // Récupérer les autres articles (suggestions)
        List<ArticleWithLikesDTO> suggestions = articlesWithLikes.size() > 1
            ? articlesWithLikes.subList(1, articlesWithLikes.size())
            : articlesWithLikes;

        model.addAttribute("topArticle", topArticle);
        model.addAttribute("suggestions", suggestions);
        model.addAttribute("categories", articleService.getAllCategories());

        return "public/home";
    }

    @GetMapping("/articles/{slug}")
    public String articleDetail(@PathVariable String slug, Model model) {
        Optional<Articles> article = articleService.getArticleBySlug(slug);

        if (article.isPresent()) {
            model.addAttribute("article", article.get());
            model.addAttribute("categories", articleService.getAllCategories());
            return "public/article-detail";
        } else {
            return "redirect:/public/";
        }
    }
}
